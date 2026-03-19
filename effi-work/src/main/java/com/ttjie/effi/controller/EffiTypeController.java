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
import com.ttjie.common.core.domain.entity.SysDept;
import com.ttjie.common.enums.BusinessType;
import com.ttjie.effi.domain.EffiType;
import com.ttjie.effi.service.IEffiTypeService;
import com.ttjie.system.service.ISysDeptService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工种类型Controller
 *
 * @author ttjie
 */
@RequestMapping("/effi/effi_type")
public class EffiTypeController extends BaseController
{
    @Autowired
    protected IEffiTypeService effiTypeService;

    @Autowired
    private ISysDeptService sysDeptService;

    /**
     * 查询工种类型列表
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiType effiType)
    {
        startPage();
        List<EffiType> list = effiTypeService.selectEffiTypeList(effiType);
        return getDataTable(list);
    }

    /**
     * 导出工种类型列表
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:export')")
    @Log(title = "工种类型", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiType effiType)
    {
        List<EffiType> list = effiTypeService.selectEffiTypeList(effiType);
        ExcelUtil<EffiType> util = new ExcelUtil<EffiType>(EffiType.class);
        util.exportExcel(response, list, "工种类型数据");
    }

    /**
     * 获取工种类型详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTypeService.selectEffiTypeById(id));
    }

    /**
     * 新增工种类型
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:add')")
    @Log(title = "工种类型", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiType effiType)
    {
        return toAjax(effiTypeService.insertEffiType(effiType));
    }

    /**
     * 修改工种类型
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:edit')")
    @Log(title = "工种类型", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiType effiType)
    {
        return toAjax(effiTypeService.updateEffiType(effiType));
    }

    /**
     * 删除工种类型
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:remove')")
    @Log(title = "工种类型", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTypeService.deleteEffiTypeByIds(ids));
    }

    /**
     * 根据任务ID查询可用工种列表
     *
     * @param taskId 任务ID
     * @return 工种列表
     */
    @GetMapping("/listByTask/{taskId}")
    public AjaxResult listByTask(@PathVariable Long taskId)
    {
        EffiType query = new EffiType();
        query.setTaskId(taskId);
        List<EffiType> list = effiTypeService.selectEffiTypeList(query);
        return success(list);
    }

    /**
     * 根据工作ID查询可用工种列表
     *
     * @param workId 工作ID
     * @return 工种列表
     */
    @GetMapping("/listByWork/{workId}")
    public AjaxResult listByWork(@PathVariable Long workId)
    {
        EffiType query = new EffiType();
        query.setWorkId(workId);
        List<EffiType> list = effiTypeService.selectEffiTypeList(query);
        return success(list);
    }

    /**
     * 根据项目ID查询可用工种列表
     *
     * @param projectId 项目ID
     * @return 工种列表
     */
    @GetMapping("/listByProject/{projectId}")
    public AjaxResult listByProject(@PathVariable Long projectId)
    {
        EffiType query = new EffiType();
        query.setProjectId(projectId);
        List<EffiType> list = effiTypeService.selectEffiTypeList(query);
        return success(list);
    }

    /**
     * 获取所有工种字典（用于下拉选择）
     *
     * @return 工种字典列表
     */
    @GetMapping("/dict")
    public AjaxResult dict()
    {
        List<EffiType> list = effiTypeService.selectEffiTypeList(new EffiType());
        return success(list);
    }

    /**
     * 根据部门ID筛选工种列表（用于按项目筛选）
     *
     * @param deptId 部门ID（sys_dept.dept_id）
     * @return 该部门项目下使用的工种列表
     */
    @GetMapping("/listByDept/{deptId}")
    public AjaxResult listByDept(@PathVariable Long deptId)
    {
        EffiType query = new EffiType();
        query.setDeptId(deptId);
        List<EffiType> list = effiTypeService.selectEffiTypeList(query);
        return success(list);
    }

    /**
     * 获取项目部门列表（dept_name 包含"项目"的部门）
     * 用于工种列表页的项目筛选下拉
     *
     * @return 项目部门列表
     */
    @GetMapping("/projectDepts")
    public AjaxResult projectDepts()
    {
        SysDept query = new SysDept();
        query.setDeptName("项目");
        List<SysDept> list = sysDeptService.selectDeptList(query);
        return success(list);
    }
}
