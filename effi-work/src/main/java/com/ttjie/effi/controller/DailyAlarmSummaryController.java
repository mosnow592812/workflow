package com.ttjie.effi.controller;

import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.effi.dto.DailyAlarmQueryDTO;
import com.ttjie.effi.service.IDailyAlarmSummaryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 日常告警汇总 Controller
 *
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/dailyAlarm")
public class DailyAlarmSummaryController extends BaseController {

    @Autowired
    private IDailyAlarmSummaryService dailyAlarmSummaryService;

    /**
     * 查询日常告警汇总列表
     */
    @PreAuthorize("@ss.hasPermi('effi:dailyAlarm:list')")
    @GetMapping("/list")
    public AjaxResult list(DailyAlarmQueryDTO query) {
        return success(dailyAlarmSummaryService.querySummary(query));
    }
}
