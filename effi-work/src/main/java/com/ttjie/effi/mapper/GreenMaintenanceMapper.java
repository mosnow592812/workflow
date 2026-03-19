package com.ttjie.effi.mapper;

import com.ttjie.effi.vo.GreenMaintenanceDailyVO;
import com.ttjie.effi.vo.GreenMaintenanceSummaryVO;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 绿地养护日志 Mapper
 */
public interface GreenMaintenanceMapper {

    /**
     * 按月汇总工作区域 × 工种的工作次数
     *
     * @param startMonth 开始年月 yyyy-MM
     * @param endMonth   结束年月 yyyy-MM
     * @param spaceId    区域ID（可选）
     * @param deptId     部门ID（可选）
     */
    List<GreenMaintenanceSummaryVO> selectMonthSummary(
            @Param("startMonth") String startMonth,
            @Param("endMonth")   String endMonth,
            @Param("spaceId")    String spaceId,
            @Param("deptId")     Long deptId
    );

    /**
     * 查询某区域某月每日工种及工人
     *
     * @param spaceId   区域ID
     * @param yearMonth yyyy-MM
     */
    List<GreenMaintenanceDailyVO> selectDailyDetail(
            @Param("spaceId")    String spaceId,
            @Param("yearMonth")  String yearMonth
    );
}
