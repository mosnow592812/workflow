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
import com.ruoyi.workflow.domain.WkWorkTask;
import com.ruoyi.workflow.service.IWkWorkTaskService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 工作任务Controller
 * 
 * @author ruoyi
 */
@RequestMapping("/workflow/task")
public class WkWorkTaskController extends BaseController
{
    @Autowired
    protected IWkWorkTaskService wkWorkTaskService;

    /**
     * 查询工作任务列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkWorkTask wkWorkTask)
    {
        startPage();
        List<WkWorkTask> list = wkWorkTaskService.selectWkWorkTaskList(wkWorkTask);
        return getDataTable(list);
    }

    /**
     * 导出工作任务列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:export')")
    @Log(title = "工作任务", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkWorkTask wkWorkTask)
    {
        List<WkWorkTask> list = wkWorkTaskService.selectWkWorkTaskList(wkWorkTask);
        ExcelUtil<WkWorkTask> util = new ExcelUtil<WkWorkTask>(WkWorkTask.class);
        util.exportExcel(response, list, "工作任务数据");
    }

    /**
     * 获取工作任务详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkWorkTaskService.selectWkWorkTaskById(id));
    }

    /**
     * 新增工作任务
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:add')")
    @Log(title = "工作任务", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkWorkTask wkWorkTask)
    {
        return toAjax(wkWorkTaskService.insertWkWorkTask(wkWorkTask));
    }

    /**
     * 修改工作任务
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:edit')")
    @Log(title = "工作任务", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkWorkTask wkWorkTask)
    {
        return toAjax(wkWorkTaskService.updateWkWorkTask(wkWorkTask));
    }

    /**
     * 删除工作任务
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:remove')")
    @Log(title = "工作任务", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkWorkTaskService.deleteWkWorkTaskByIds(ids));
    }
                
    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:add')")
    @GetMapping(value = "/wk_work/dict")
    public AjaxResult fetchwk_workDict()
    {
        return success(wkWorkTaskService.fetchDict("wk_work"));
    }

    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('workflow:task:add')")
    @GetMapping(value = "/sys_user/dict")
    public AjaxResult fetchsys_userDict()
    {
        return success(wkWorkTaskService.fetchDict("sys_user"));
    }
}
