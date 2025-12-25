package com.ttjie.effi.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ttjie.common.annotation.Log;
import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.enums.BusinessType;
import com.ttjie.effi.domain.EffiBatchLog;
import com.ttjie.effi.service.IEffiBatchLogService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 批量操作记录Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/batch_log")
public class EffiBatchLogController extends BaseController
{
    @Autowired
    protected IEffiBatchLogService effiBatchLogService;

    /**
     * 查询批量操作记录列表
     */
    @PreAuthorize("@ss.hasPermi('effi:batch_log:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiBatchLog effiBatchLog)
    {
        startPage();
        List<EffiBatchLog> list = effiBatchLogService.selectEffiBatchLogList(effiBatchLog);
        return getDataTable(list);
    }

    /**
     * 导出批量操作记录列表
     */
    @PreAuthorize("@ss.hasPermi('effi:batch_log:export')")
    @Log(title = "批量操作记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiBatchLog effiBatchLog)
    {
        List<EffiBatchLog> list = effiBatchLogService.selectEffiBatchLogList(effiBatchLog);
        ExcelUtil<EffiBatchLog> util = new ExcelUtil<EffiBatchLog>(EffiBatchLog.class);
        util.exportExcel(response, list, "批量操作记录数据");
    }

    /**
     * 获取批量操作记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:batch_log:query')")
    @GetMapping(value = "/{operationNo}")
    public AjaxResult getInfo(@PathVariable("operationNo") String operationNo)
    {
        return success(effiBatchLogService.selectEffiBatchLogByOperationNo(operationNo));
    }

    /**
     * 新增批量操作记录
     */
    @PreAuthorize("@ss.hasPermi('effi:batch_log:add')")
    @Log(title = "批量操作记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiBatchLog effiBatchLog)
    {
        return toAjax(effiBatchLogService.insertEffiBatchLog(effiBatchLog));
    }

    /**
     * 修改批量操作记录
     */
    @PreAuthorize("@ss.hasPermi('effi:batch_log:edit')")
    @Log(title = "批量操作记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiBatchLog effiBatchLog)
    {
        return toAjax(effiBatchLogService.updateEffiBatchLog(effiBatchLog));
    }

    /**
     * 删除批量操作记录
     */
    @PreAuthorize("@ss.hasPermi('effi:batch_log:remove')")
    @Log(title = "批量操作记录", businessType = BusinessType.DELETE)
	@DeleteMapping("/{operationNos}")
    public AjaxResult remove(@PathVariable String[] operationNos)
    {
        return toAjax(effiBatchLogService.deleteEffiBatchLogByOperationNos(operationNos));
    }
}
