package com.ttjie.effi.service;

import com.ttjie.effi.dto.DailyAlarmQueryDTO;
import com.ttjie.effi.vo.DailyAlarmSummaryVO;
import java.util.List;

/**
 * 日常告警汇总 Service 接口
 *
 * @author ttjie
 */
public interface IDailyAlarmSummaryService {

    /**
     * 查询日常告警汇总列表
     *
     * @param query 查询参数
     * @return 汇总结果
     */
    List<DailyAlarmSummaryVO> querySummary(DailyAlarmQueryDTO query);
}
