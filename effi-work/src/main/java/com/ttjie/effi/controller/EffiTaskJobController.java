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
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.service.IEffiTaskJobService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 任务绑定工作Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/taskJobRelate")
public class EffiTaskJobController extends BaseController
{
    @Autowired
    protected IEffiTaskJobService effiTaskJobService;

    /**
     * 查询任务绑定工作列表
     */
    @PreAuthorize("@ss.hasPermi('effi:taskJobRelate:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTaskJob effiTaskJob)
    {
        startPage();
        List<EffiTaskJob> list = effiTaskJobService.selectEffiTaskJobList(effiTaskJob);
        return getDataTable(list);
    }

    /**
     * 导出任务绑定工作列表
     */
    @PreAuthorize("@ss.hasPermi('effi:taskJobRelate:export')")
    @Log(title = "任务绑定工作", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTaskJob effiTaskJob)
    {
        List<EffiTaskJob> list = effiTaskJobService.selectEffiTaskJobList(effiTaskJob);
        ExcelUtil<EffiTaskJob> util = new ExcelUtil<EffiTaskJob>(EffiTaskJob.class);
        util.exportExcel(response, list, "任务绑定工作数据");
    }

    /**
     * 获取任务绑定工作详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:taskJobRelate:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTaskJobService.selectEffiTaskJobById(id));
    }

    /**
     * 新增任务绑定工作
     */
    @PreAuthorize("@ss.hasPermi('effi:taskJobRelate:add')")
    @Log(title = "任务绑定工作", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTaskJob effiTaskJob)
    {
        return toAjax(effiTaskJobService.insertEffiTaskJob(effiTaskJob));
    }

    /**
     * 修改任务绑定工作
     */
    @PreAuthorize("@ss.hasPermi('effi:taskJobRelate:edit')")
    @Log(title = "任务绑定工作", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTaskJob effiTaskJob)
    {
        int count = effiTaskJobService.updateEffiTaskJob(effiTaskJob);
        return toAjax(count);
    }

    /**
     * 删除任务绑定工作
     */
    @PreAuthorize("@ss.hasPermi('effi:taskJobRelate:remove')")
    @Log(title = "任务绑定工作", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTaskJobService.deleteEffiTaskJobByIds(ids));
    }
}
