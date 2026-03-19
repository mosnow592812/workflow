package com.ttjie.effi.service.impl;

import com.ttjie.effi.mapper.GreenMaintenanceMapper;
import com.ttjie.effi.service.IGreenMaintenanceService;
import com.ttjie.effi.vo.GreenMaintenanceDailyVO;
import com.ttjie.effi.vo.GreenMaintenanceSummaryVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * 绿地养护日志 Service 实现
 */
@Service
public class GreenMaintenanceServiceImpl implements IGreenMaintenanceService {

    @Autowired
    private GreenMaintenanceMapper greenMaintenanceMapper;

    private static final DateTimeFormatter MONTH_FMT = DateTimeFormatter.ofPattern("yyyy-MM");

    @Override
    public List<Map<String, Object>> queryMonthlySummary(
            String startMonth, String endMonth,
            String spaceId, Long deptId) {

        // 1. 生成查询范围内所有月份列表
        YearMonth start = YearMonth.parse(startMonth, MONTH_FMT);
        YearMonth end   = YearMonth.parse(endMonth,   MONTH_FMT);
        List<String> months = new ArrayList<>();
        YearMonth cur = start;
        while (!cur.isAfter(end)) {
            months.add(cur.format(MONTH_FMT));
            cur = cur.plusMonths(1);
        }

        // 2. 查询有数据的汇总行
        List<GreenMaintenanceSummaryVO> rawList = greenMaintenanceMapper.selectMonthSummary(
                startMonth, endMonth, spaceId, deptId);

        // 3. 按 "spaceId|jobName" 分组（相同区域+相同工种名合并），构建行结构，没有数据的月份补0
        Map<String, Map<String, Object>> rowMap = new LinkedHashMap<>();
        if (rawList != null) {
            for (GreenMaintenanceSummaryVO vo : rawList) {
                // key 用 jobName（即 typeId 字段现在存的是 job_name），保证同名工种跨任务汇总
                String key = vo.getSpaceId() + "|" + vo.getJobTitle();
                Map<String, Object> row = rowMap.get(key);
                if (row == null) {
                    row = new LinkedHashMap<>();
                    row.put("spaceId",    vo.getSpaceId());
                    row.put("spaceTitle", vo.getSpaceTitle());
                    row.put("typeId",     vo.getJobTitle());   // typeId 用 jobName 保持唯一性
                    row.put("jobTitle",   vo.getJobTitle());
                    // 预填所有月份为 0
                    for (String m : months) {
                        row.put(m, 0);
                    }
                    rowMap.put(key, row);
                }
                // 累加同月同工种的工作次数（同名工种可能来自多条记录）
                int existing = (int) row.getOrDefault(vo.getYearMonth(), 0);
                row.put(vo.getYearMonth(), existing + vo.getWorkCount());
            }
        }

        // 4. 将 months 列表也放到每行（方便前端知道列顺序）
        List<Map<String, Object>> result = new ArrayList<>(rowMap.values());
        for (Map<String, Object> row : result) {
            row.put("_months", months);
        }

        // 如果结果为空，仍然返回 months 信息给前端
        if (result.isEmpty()) {
            Map<String, Object> meta = new LinkedHashMap<>();
            meta.put("_months", months);
            meta.put("_empty", true);
            result.add(meta);
        }

        return result;
    }

    @Override
    public List<GreenMaintenanceDailyVO> queryDailyDetail(String spaceId, String yearMonth) {
        return greenMaintenanceMapper.selectDailyDetail(spaceId, yearMonth);
    }
}
