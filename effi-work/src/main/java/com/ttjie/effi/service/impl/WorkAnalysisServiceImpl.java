package com.ttjie.effi.service.impl;

import com.ttjie.effi.domain.EffiWorkRestConfig;
import com.ttjie.effi.dto.WorkAnalysisQueryDTO;
import com.ttjie.effi.mapper.WorkAnalysisMapper;
import com.ttjie.effi.service.IEffiWorkRestConfigService;
import com.ttjie.effi.service.IWorkAnalysisService;
import com.ttjie.effi.vo.FenceAlarmVO;
import com.ttjie.effi.vo.WorkAnalysisVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 员工工作分析 Service 实现
 * 工作时长计算策略：
 *   取该员工在该围栏内「当天第一次进入时间」到「最后一次离开时间」的差值，
 *   再减去与午休时段的交叉时长。
 *   若无离开记录，则以 workEnd 作为离开时间。
 */
@Service
public class WorkAnalysisServiceImpl implements IWorkAnalysisService {

    @Autowired
    private WorkAnalysisMapper workAnalysisMapper;

    @Autowired
    private IEffiWorkRestConfigService restConfigService;

    private static final SimpleDateFormat SDF_DATETIME = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    private static final SimpleDateFormat SDF_TIME     = new SimpleDateFormat("HH:mm");

    @Override
    public List<WorkAnalysisVO> queryAnalysis(WorkAnalysisQueryDTO query) {

        // 1. 获取午休/工作时间配置
        EffiWorkRestConfig config;
        if (query.getRestConfigId() != null) {
            config = restConfigService.selectById(query.getRestConfigId());
        } else {
            config = restConfigService.selectDefault();
        }
        String restStart = (config != null && config.getRestStart() != null) ? config.getRestStart() : "11:00";
        String restEnd   = (config != null && config.getRestEnd()   != null) ? config.getRestEnd()   : "13:00";
        String workStart = (config != null && config.getWorkStart() != null) ? config.getWorkStart() : "06:30";
        String workEnd   = (config != null && config.getWorkEnd()   != null) ? config.getWorkEnd()   : "18:00";

        // 2. 处理时间范围（默认今天）
        Date startTime = buildDayStart(query.getStartDate());
        Date endTime   = buildDayEnd(query.getEndDate());

        // 3. 主查询（进出次数）
        List<WorkAnalysisVO> result = workAnalysisMapper.selectAnalysisList(
                startTime, endTime,
                query.getImei(),
                query.getDeviceName(),
                query.getFenceName(),
                query.getTaskId(),
                restStart,restEnd,
                workStart, workEnd
        );

        if (result == null || result.isEmpty()) {
            return result;
        }

        // 4. 收集所有 imei，批量查询进出告警明细
        List<String> imeis = result.stream()
                .map(WorkAnalysisVO::getImei)
                .filter(Objects::nonNull)
                .distinct()
                .collect(Collectors.toList());

        List<FenceAlarmVO> alarmList = workAnalysisMapper.selectFenceAlarms(
                imeis, startTime, endTime, workStart, workEnd);

        // 5. 按 imei + fenceName 分组告警，key = "imei|fenceName"
        Map<String, List<FenceAlarmVO>> alarmMap = new HashMap<>();
        if (alarmList != null) {
            for (FenceAlarmVO alarm : alarmList) {
                String key = alarm.getImei() + "|" + alarm.getFenceName();
                alarmMap.computeIfAbsent(key, k -> new ArrayList<>()).add(alarm);
            }
        }

        // 6. 解析午休时段（HH:mm -> 当天 Calendar 用于比较）
        int[] restStartHm = parseHm(restStart);
        int[] restEndHm   = parseHm(restEnd);
        int[] workEndHm   = parseHm(workEnd);

        // 7. 为每条结果计算工作时长
        for (WorkAnalysisVO vo : result) {
            String key = vo.getImei() + "|" + vo.getFenceName();
            List<FenceAlarmVO> alarms = alarmMap.getOrDefault(key, Collections.emptyList());
            // 已按 alarm_time ASC 排序
            calcWorkDuration(vo, alarms, restStartHm, restEndHm, workEndHm);
        }

        return result;
    }

    /**
     * 计算单个 (imei, fenceName) 的工作时长：
     *   - 首次进入时间：取第一条 isEnter=1 的告警时间
     *   - 最后离开时间：取最后一条 isEnter=0 的告警时间；若无，则以当天 workEnd 代替
     *   - 工作时长 = (最后离开 - 首次进入) - 午休交叉时长
     */
    private void calcWorkDuration(WorkAnalysisVO vo, List<FenceAlarmVO> alarms,
                                  int[] restStartHm, int[] restEndHm, int[] workEndHm) {
        Date firstEnter = null;
        Date lastExit   = null;

        for (FenceAlarmVO alarm : alarms) {
            if (alarm.getAlarmTime() == null) continue;
            if (Integer.valueOf(1).equals(alarm.getIsEnter())) {
                if (firstEnter == null) {
                    firstEnter = alarm.getAlarmTime(); // 第一条进入
                }
            } else {
                lastExit = alarm.getAlarmTime(); // 持续更新，最终是最后一条离开
            }
        }

        if (firstEnter == null) {
            // 没有进入记录，工作时长为 0
            vo.setWorkDuration(0L);
            return;
        }

        // 若没有离开记录，以当天 workEnd 作为结束时间
        if (lastExit == null || lastExit.before(firstEnter)) {
            Calendar cal = Calendar.getInstance();
            cal.setTime(firstEnter);
            cal.set(Calendar.HOUR_OF_DAY, workEndHm[0]);
            cal.set(Calendar.MINUTE, workEndHm[1]);
            cal.set(Calendar.SECOND, 0);
            lastExit = cal.getTime();
        }

        // 设置展示字段
        synchronized (SDF_DATETIME) {
            vo.setFenceEnterTime(SDF_DATETIME.format(firstEnter));
            vo.setFenceExitTime(SDF_DATETIME.format(lastExit));
        }

        // 原始差值（秒）
        long totalSeconds = (lastExit.getTime() - firstEnter.getTime()) / 1000;
        if (totalSeconds <= 0) {
            vo.setWorkDuration(0L);
            return;
        }

        // 计算首次进入~最后离开 与 午休时段 的交叉秒数
        long restSeconds = calcRestOverlap(firstEnter, lastExit, restStartHm, restEndHm);

        long workSeconds = Math.max(0, totalSeconds - restSeconds);
        vo.setWorkDuration(workSeconds);
    }

    /**
     * 计算 [start, end] 与当天午休时段 [restStart, restEnd] 的交叉秒数
     */
    private long calcRestOverlap(Date start, Date end, int[] restStartHm, int[] restEndHm) {
        // 构造与 start 同一天的午休开始/结束时间
        Calendar restS = Calendar.getInstance();
        restS.setTime(start);
        restS.set(Calendar.HOUR_OF_DAY, restStartHm[0]);
        restS.set(Calendar.MINUTE, restStartHm[1]);
        restS.set(Calendar.SECOND, 0);
        restS.set(Calendar.MILLISECOND, 0);

        Calendar restE = Calendar.getInstance();
        restE.setTime(start);
        restE.set(Calendar.HOUR_OF_DAY, restEndHm[0]);
        restE.set(Calendar.MINUTE, restEndHm[1]);
        restE.set(Calendar.SECOND, 0);
        restE.set(Calendar.MILLISECOND, 0);

        // 交叉 = max(0, min(end, restEnd) - max(start, restStart))
        long overlapStart = Math.max(start.getTime(), restS.getTimeInMillis());
        long overlapEnd   = Math.min(end.getTime(),   restE.getTimeInMillis());
        if (overlapEnd <= overlapStart) return 0;
        return (overlapEnd - overlapStart) / 1000;
    }

    /** 解析 "HH:mm" 为 [hour, minute] */
    private int[] parseHm(String hm) {
        try {
            String[] parts = hm.split(":");
            return new int[]{ Integer.parseInt(parts[0]), Integer.parseInt(parts[1]) };
        } catch (Exception e) {
            return new int[]{ 0, 0 };
        }
    }

    private Date buildDayStart(Date date) {
        Calendar cal = Calendar.getInstance();
        if (date != null) cal.setTime(date);
        cal.set(Calendar.HOUR_OF_DAY, 0);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        return cal.getTime();
    }

    private Date buildDayEnd(Date date) {
        Calendar cal = Calendar.getInstance();
        if (date != null) cal.setTime(date);
        cal.set(Calendar.HOUR_OF_DAY, 23);
        cal.set(Calendar.MINUTE, 59);
        cal.set(Calendar.SECOND, 59);
        cal.set(Calendar.MILLISECOND, 999);
        return cal.getTime();
    }
}
