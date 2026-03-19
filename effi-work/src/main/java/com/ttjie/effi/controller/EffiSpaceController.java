package com.ttjie.effi.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ttjie.common.core.domain.entity.SysDept;
import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.system.service.ISysDeptService;
import com.ttjie.system.service.ISysDictTypeService;
import com.ttjie.system.service.ISysUserService;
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
import com.ttjie.effi.domain.EffiSpace;
import com.ttjie.effi.service.IEffiSpaceService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工作场地Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/space")
public class EffiSpaceController extends BaseController
{
    @Autowired
    protected IEffiSpaceService effiSpaceService;

    @Autowired
    private ISysUserService userService;

    @Autowired
    private ISysDeptService deptService;

    @Autowired
    private ISysDictTypeService dictTypeService;
    /**
     * 查询工作场地列表
     */
    @PreAuthorize("@ss.hasPermi('effi:space:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiSpace effiSpace)
    {
        startPage();
        List<EffiSpace> list = effiSpaceService.selectEffiSpaceList(effiSpace);
        return getDataTable(list);
    }

    /**
     * 导出工作场地列表
     */
    @PreAuthorize("@ss.hasPermi('effi:space:export')")
    @Log(title = "工作场地", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiSpace effiSpace)
    {
        List<EffiSpace> list = effiSpaceService.selectEffiSpaceList(effiSpace);
        ExcelUtil<EffiSpace> util = new ExcelUtil<EffiSpace>(EffiSpace.class);
        util.exportExcel(response, list, "工作场地数据");
    }

    /**
     * 获取工作场地详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:space:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiSpaceService.selectEffiSpaceById(id));
    }

    /**
     * 新增工作场地
     */
    @PreAuthorize("@ss.hasPermi('effi:space:add')")
    @Log(title = "工作场地", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiSpace effiSpace)
    {
        return toAjax(effiSpaceService.insertEffiSpace(effiSpace));
    }

    /**
     * 修改工作场地
     */
    @PreAuthorize("@ss.hasPermi('effi:space:edit')")
    @Log(title = "工作场地", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiSpace effiSpace)
    {
        return toAjax(effiSpaceService.updateEffiSpace(effiSpace));
    }
        
    /**
     * 删除工作场地
     */
    @PreAuthorize("@ss.hasPermi('effi:space:remove')")
    @Log(title = "工作场地", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiSpaceService.deleteEffiSpaceByIds(ids));
    }
        
    /**
     * 获取字典,公用
     */
    @GetMapping(value = "/effi_tq_fence/dict")
    public AjaxResult fetcheffi_tq_fenceDict()
    {
        return success(effiSpaceService.fetchDict("effi_tq_fence"));
    }


    /**
     * 获取用户列表（巡查员）
     */
    @GetMapping(value = "/users")
    public AjaxResult getUserList()
    {
        // 获取所有用户列表，前端可以根据需要筛选
//        SysUser sysUser = new SysUser();
//        sysUser.setRoleId(Long.valueOf("4"));
//        return success(userService.selectUserList(sysUser));
        return success(userService.selectUseRoleList(Long.valueOf("4")));
    }

    /**
     * 获取部门列表（项目）
     */
    @GetMapping(value = "/depts")
    public AjaxResult getDeptList()
    {
        // 获取所有部门列表，前端筛选包含"项目"的部门
        SysDept sysDept = new SysDept();
        return success(deptService.selectDeptList(sysDept));
    }

    /**
     * 获取土地等级字典数据
     */
    @GetMapping(value = "/landGrades")
    public AjaxResult getLandGrades()
    {
        return success(dictTypeService.selectDictDataByType("effi_land_grade"));
    }
}
