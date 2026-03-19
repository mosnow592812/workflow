package com.ttjie.effi.controller;

import java.util.Arrays;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ttjie.effi.dto.EffiTaskWorkDTO;
import com.ttjie.effi.pojo.TaskWorkPOJO;
import com.ttjie.effi.service.IEffiTaskJobService;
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
import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.service.IEffiTaskService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 任务Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/task")
public class EffiTaskController extends BaseController
{
    @Autowired
    protected IEffiTaskService effiTaskService;

    @Autowired
    protected IEffiTaskJobService effiTaskJobService;

    /**
     * 查询任务列表
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTask effiTask)
    {
        startPage();
//        List<TaskWorkPOJO> list = effiTaskService.selectEffiTaskList(effiTask);
        // 修改 TaskWorkPOJO
        List<TaskWorkPOJO> list = effiTaskService.selectEffiTaskList(effiTask); // 查询主任务
        list.stream().forEach(d->{
            d.setWorkMapDTOList(effiTaskJobService.selectTaskUserList(d.getTaskId()));
        });
        return getDataTable(list);
    }

    /**
     * 导出任务列表
     */
    @PreAuthorize("@ss.hasPermi('effi:task:export')")
    @Log(title = "任务", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTask effiTask)
    {
        List<TaskWorkPOJO> list = effiTaskService.selectEffiTaskList(effiTask);
        ExcelUtil<TaskWorkPOJO> util = new ExcelUtil<TaskWorkPOJO>(TaskWorkPOJO.class);
        util.exportExcel(response, list, "任务数据");
    }

    /**
     * 获取任务详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:task:query')")
    @GetMapping(value = "/{taskId}")
    public AjaxResult getInfo(@PathVariable("taskId") String taskId)
    {
        return success(effiTaskService.selectEffiTaskByTaskId(taskId));
    }

    /**
     * 新增任务
     */
    @PreAuthorize("@ss.hasPermi('effi:task:add')")
    @Log(title = "任务", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTaskWorkDTO taskWorkDTO)
    {
        return toAjax(effiTaskService.insertTaskWork(taskWorkDTO));
    }
//    @PreAuthorize("@ss.hasPermi('effi:task:add')")
//    @Log(title = "任务", businessType = BusinessType.INSERT)
//    @PostMapping
//    public AjaxResult add(@RequestBody EffiTask effiTask)
//    {
//        return toAjax(effiTaskService.insertEffiTask(effiTask));
//    }

    /**
     * 修改任务
     */
    @PreAuthorize("@ss.hasPermi('effi:task:edit')")
    @Log(title = "任务", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTask effiTask)
    {
        return toAjax(effiTaskService.updateEffiTask(effiTask));
    }

    /**
     * 删除任务
     */
    @PreAuthorize("@ss.hasPermi('effi:task:remove')")
    @Log(title = "任务", businessType = BusinessType.DELETE)
	@DeleteMapping("/{taskIds}")
    public AjaxResult remove(@PathVariable String[] taskIds)
    {
        System.out.println("taskIds = 111111111111111111111111");
        return toAjax(effiTaskService.deleteEffiTaskByTaskIds(taskIds));
    }
        
    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('effi:task:add')")
    @GetMapping(value = "/effi_space/dict")
    public AjaxResult fetcheffi_spaceDict()
    {
        return success(effiTaskService.fetchDict("effi_space"));
    }


}
