package com.ttjie.effi.controller.ext;

import com.ttjie.common.annotation.Log;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.common.core.domain.model.LoginUser;
import com.ttjie.common.core.page.TableDataInfo;
import com.ttjie.common.enums.BusinessType;
import com.ttjie.common.utils.SecurityUtils;
import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.dto.EffiTaskWorkDTO;
import com.ttjie.effi.mapper.EffiTaskMapper;
import com.ttjie.effi.service.IEffiTaskService;
import com.ttjie.effi.service.IEffiTaskUserService;
import com.ttjie.system.mapper.SysUserMapper;
import com.ttjie.system.service.ISysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import com.ttjie.effi.controller.EffiTaskController;

import java.util.ArrayList;
import java.util.List;

/**
 * 任务Controller
 * 
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/task")
public class EffiTaskExtController extends EffiTaskController {

    @Autowired
    private ISysUserService userService;

    @Autowired
    private IEffiTaskService taskService;

    @Autowired
    private IEffiTaskUserService taskUserService;
    /**
     * 获取当前管理者用户列表
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryEmployee")
    public AjaxResult list(SysUser user)
    {
        // 如果不是管理员查询当前街道下所有员工、巡检员
        LoginUser loginUser =  SecurityUtils.getLoginUser();
        if(SecurityUtils.isAdmin(loginUser.getUserId())){
            return AjaxResult.success();
        }else{
            List<SysUser> userList = userService.getUsersInCurrentDeptExcludingManager();
           return AjaxResult.success(userList);
        }
    }

//    @PreAuthorize("@ss.hasPermi('effi:task:add')")
//    @Log(title = "任务", businessType = BusinessType.INSERT)
//    @PostMapping
//    public AjaxResult insertTask(@RequestBody EffiTaskWorkDTO taskWorkDTO) {
//        return toAjax(taskService.insertTaskWork(taskWorkDTO));
//    }

    /**
     * 查询任务列表
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryOwnList/{userId}")
    public TableDataInfo queryOwnList(@PathVariable("userId") Long userId)
    {
        return getDataTable(taskUserService.selectOwnTaskList(userId));
    }

    /**
     * 查询巡检员任务数据
     * @param userId
     * @return
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryAllTask/{userId}")
    public TableDataInfo queryAllTask(@PathVariable("userId") Long userId)
    {

        return getDataTable(taskUserService.selectAllUncheckTaskList(userId));
    }


}
