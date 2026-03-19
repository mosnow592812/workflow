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
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.service.IEffiTaskUserService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 任务绑定员工Controller
 *
 * @author ttjie
 */
@RequestMapping("/effi/taskUserJob")
public class EffiTaskUserController extends BaseController
{
    @Autowired
    protected IEffiTaskUserService effiTaskUserService;

    /**
     * 查询任务绑定员工列表
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserJob:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTaskUser effiTaskUser)
    {
        startPage();
        List<EffiTaskUser> list = effiTaskUserService.selectEffiTaskUserList(effiTaskUser);
        return getDataTable(list);
    }

    /**
     * 导出任务绑定员工列表
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserJob:export')")
    @Log(title = "任务绑定员工", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTaskUser effiTaskUser)
    {
        List<EffiTaskUser> list = effiTaskUserService.selectEffiTaskUserList(effiTaskUser);
        ExcelUtil<EffiTaskUser> util = new ExcelUtil<EffiTaskUser>(EffiTaskUser.class);
        util.exportExcel(response, list, "任务绑定员工数据");
    }

    /**
     * 获取任务绑定员工详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserJob:query')")
    @GetMapping(value = "/{jobId}")
    public AjaxResult getInfo(@PathVariable("jobId") String jobId)
    {
        return success(effiTaskUserService.selectEffiTaskUserByJobId(jobId));
    }

    /**
     * 新增任务绑定员工
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserJob:add')")
    @Log(title = "任务绑定员工", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTaskUser effiTaskUser)
    {
        return toAjax(effiTaskUserService.insertEffiTaskUser(effiTaskUser));
    }

    /**
     * 修改任务绑定员工
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserJob:edit')")
    @Log(title = "任务绑定员工", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTaskUser effiTaskUser)
    {
        return toAjax(effiTaskUserService.updateEffiTaskUser(effiTaskUser));
    }

    /**
     * 删除任务绑定员工
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserJob:remove')")
    @Log(title = "任务绑定员工", businessType = BusinessType.DELETE)
    @DeleteMapping("/{jobIds}")
    public AjaxResult remove(@PathVariable String[] jobIds)
    {
        return toAjax(effiTaskUserService.deleteEffiTaskUserByJobIds(jobIds));
    }
}
