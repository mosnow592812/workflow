package com.ruoyi.workflow.controller;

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
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.workflow.domain.WkWorkTaskNorm;
import com.ruoyi.workflow.service.IWkWorkTaskNormService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 任务指标结果Controller
 * 
 * @author ruoyi
 */
@RequestMapping("/workflow/tast_norm")
public class WkWorkTaskNormController extends BaseController
{
    @Autowired
    protected IWkWorkTaskNormService wkWorkTaskNormService;

    /**
     * 查询任务指标结果列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkWorkTaskNorm wkWorkTaskNorm)
    {
        startPage();
        List<WkWorkTaskNorm> list = wkWorkTaskNormService.selectWkWorkTaskNormList(wkWorkTaskNorm);
        return getDataTable(list);
    }

    /**
     * 导出任务指标结果列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:export')")
    @Log(title = "任务指标结果", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkWorkTaskNorm wkWorkTaskNorm)
    {
        List<WkWorkTaskNorm> list = wkWorkTaskNormService.selectWkWorkTaskNormList(wkWorkTaskNorm);
        ExcelUtil<WkWorkTaskNorm> util = new ExcelUtil<WkWorkTaskNorm>(WkWorkTaskNorm.class);
        util.exportExcel(response, list, "任务指标结果数据");
    }

    /**
     * 获取任务指标结果详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkWorkTaskNormService.selectWkWorkTaskNormById(id));
    }

    /**
     * 新增任务指标结果
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:add')")
    @Log(title = "任务指标结果", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkWorkTaskNorm wkWorkTaskNorm)
    {
        return toAjax(wkWorkTaskNormService.insertWkWorkTaskNorm(wkWorkTaskNorm));
    }

    /**
     * 修改任务指标结果
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:edit')")
    @Log(title = "任务指标结果", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkWorkTaskNorm wkWorkTaskNorm)
    {
        return toAjax(wkWorkTaskNormService.updateWkWorkTaskNorm(wkWorkTaskNorm));
    }

    /**
     * 删除任务指标结果
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:remove')")
    @Log(title = "任务指标结果", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkWorkTaskNormService.deleteWkWorkTaskNormByIds(ids));
    }
        
    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('workflow:tast_norm:add')")
    @GetMapping(value = "/wk_work_task/dict")
    public AjaxResult fetchwk_work_taskDict()
    {
        return success(wkWorkTaskNormService.fetchDict("wk_work_task"));
    }
}
