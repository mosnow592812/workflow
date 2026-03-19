package com.ttjie.effi.service;

import com.ttjie.effi.vo.GreenMaintenanceDailyVO;

import java.util.List;
import java.util.Map;

/**
 * 绿地养护日志 Service 接口
 */
public interface IGreenMaintenanceService {

    /**
     * 查询月汇总表（区域 × 工种 × 月，没有数据的补0）
     *
     * @param startMonth yyyy-MM
     * @param endMonth   yyyy-MM（与 startMonth 相差不超过11个月）
     * @param spaceId    区域ID（可选）
     * @param deptId     部门ID（可选）
     * @return 结构：List<Map> 每项含 spaceId/spaceTitle/typeId/jobTitle/months(Map<month,count>)
     */
    List<Map<String, Object>> queryMonthlySummary(
            String startMonth, String endMonth,
            String spaceId, Long deptId
    );

    /**
     * 查询某区域某月日历明细
     */
    List<GreenMaintenanceDailyVO> queryDailyDetail(String spaceId, String yearMonth);
}
