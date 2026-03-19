package com.ttjie.effi.controller;

import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.utils.StringUtils;
import com.ttjie.effi.service.IGreenMaintenanceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.List;
import java.util.Map;

/**
 * 绿地养护日志 Controller
 *
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/greenMaintenance")
public class GreenMaintenanceController extends BaseController {

    @Autowired
    private IGreenMaintenanceService greenMaintenanceService;

    private static final DateTimeFormatter MONTH_FMT = DateTimeFormatter.ofPattern("yyyy-MM");

    /**
     * 月汇总：区域 × 工种 × 月份工作次数
     * GET /effi/greenMaintenance/summary?startMonth=2026-01&endMonth=2026-03&spaceId=xxx
     */
    @PreAuthorize("@ss.hasPermi('effi:greenMaintenance:list')")
    @GetMapping("/summary")
    public AjaxResult summary(
            @RequestParam(value = "startMonth", required = false) String startMonth,
            @RequestParam(value = "endMonth",   required = false) String endMonth,
            @RequestParam(value = "spaceId",    required = false) String spaceId,
            @RequestParam(value = "deptId",     required = false) Long deptId) {

        // 默认：本年1月 ~ 当前月
        YearMonth now = YearMonth.now();
        if (StringUtils.isEmpty(startMonth)) {
            startMonth = now.getYear() + "-01";
        }
        if (StringUtils.isEmpty(endMonth)) {
            endMonth = now.format(MONTH_FMT);
        }

        // 校验格式
        try {
            YearMonth sm = YearMonth.parse(startMonth, MONTH_FMT);
            YearMonth em = YearMonth.parse(endMonth,   MONTH_FMT);
            if (sm.isAfter(em)) {
                return error("开始月份不能晚于结束月份");
            }
            // 最长12个月
            long monthSpan = sm.until(em, java.time.temporal.ChronoUnit.MONTHS) + 1;
            if (monthSpan > 12) {
                return error("查询时间段不能超过12个月");
            }
        } catch (DateTimeParseException e) {
            return error("月份格式不正确，请使用 yyyy-MM 格式");
        }

        List<Map<String, Object>> result = greenMaintenanceService.queryMonthlySummary(
                startMonth, endMonth, spaceId, deptId);

        AjaxResult ajax = AjaxResult.success();
        ajax.put("rows", result);
        ajax.put("startMonth", startMonth);
        ajax.put("endMonth", endMonth);
        return ajax;
    }

    /**
     * 日历明细：某区域某月每日工种及工人
     * GET /effi/greenMaintenance/daily?spaceId=1&yearMonth=2026-03
     */
    @PreAuthorize("@ss.hasPermi('effi:greenMaintenance:list')")
    @GetMapping("/daily")
    public AjaxResult daily(
            @RequestParam("spaceId")   String spaceId,
            @RequestParam("yearMonth") String yearMonth) {

        if (StringUtils.isEmpty(spaceId)) {
            return error("区域ID不能为空");
        }
        if (StringUtils.isEmpty(yearMonth)) {
            return error("年月不能为空");
        }
        return success(greenMaintenanceService.queryDailyDetail(spaceId, yearMonth));
    }
}
