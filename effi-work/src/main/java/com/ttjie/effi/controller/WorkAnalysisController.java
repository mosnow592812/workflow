package com.ttjie.effi.controller;

import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.effi.dto.WorkAnalysisQueryDTO;
import com.ttjie.effi.service.IWorkAnalysisService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 员工工作分析 Controller
 *
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/workAnalysis")
public class WorkAnalysisController extends BaseController {

    @Autowired
    private IWorkAnalysisService workAnalysisService;

    /**
     * 查询员工工作分析数据
     */
    @PreAuthorize("@ss.hasPermi('effi:workAnalysis:list')")
    @GetMapping("/list")
    public AjaxResult list(WorkAnalysisQueryDTO query) {
        return success(workAnalysisService.queryAnalysis(query));
    }
}
