package com.ttjie.effi.service.impl;

import com.ttjie.effi.domain.EffiWorkRestConfig;
import com.ttjie.effi.dto.DailyAlarmQueryDTO;
import com.ttjie.effi.mapper.DailyAlarmSummaryMapper;
import com.ttjie.effi.service.IEffiWorkRestConfigService;
import com.ttjie.effi.service.IDailyAlarmSummaryService;
import com.ttjie.effi.vo.DailyAlarmSummaryVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * 日常告警汇总 Service 实现
 *
 * @author ttjie
 */
@Service
public class DailyAlarmSummaryServiceImpl implements IDailyAlarmSummaryService {

    @Autowired
    private DailyAlarmSummaryMapper dailyAlarmSummaryMapper;

    @Autowired
    private IEffiWorkRestConfigService restConfigService;

    @Override
    public List<DailyAlarmSummaryVO> querySummary(DailyAlarmQueryDTO query) {

        // 获取时间配置
        EffiWorkRestConfig config;
        if (query.getRestConfigId() != null) {
            config = restConfigService.selectById(query.getRestConfigId());
        } else {
            config = restConfigService.selectDefault();
        }
        String restStart = (config != null && config.getRestStart() != null) ? config.getRestStart() : "12:00";
        String restEnd   = (config != null && config.getRestEnd()   != null) ? config.getRestEnd()   : "13:00";
        String workStart = (config != null && config.getWorkStart() != null) ? config.getWorkStart() : "08:00";
        String workEnd   = (config != null && config.getWorkEnd()   != null) ? config.getWorkEnd()   : "18:00";

        // 处理时间范围（默认近7天）
        Date endTime   = buildDayEnd(query.getEndDate());
        Date startTime;
        if (query.getStartDate() != null) {
            startTime = buildDayStart(query.getStartDate());
        } else {
            Calendar cal = Calendar.getInstance();
            cal.setTime(endTime);
            cal.add(Calendar.DAY_OF_MONTH, -6);
            cal.set(Calendar.HOUR_OF_DAY, 0);
            cal.set(Calendar.MINUTE, 0);
            cal.set(Calendar.SECOND, 0);
            startTime = cal.getTime();
        }

        return dailyAlarmSummaryMapper.selectDailySummaryList(
                startTime, endTime,
                query.getNickName(),
                query.getTaskId(),
                workStart, workEnd,
                restStart, restEnd
        );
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
