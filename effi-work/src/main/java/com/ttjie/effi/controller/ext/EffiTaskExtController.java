package com.ttjie.effi.controller.ext;

import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.common.core.page.TableDataInfo;
import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.domain.EffiTaskUserUpload;
import com.ttjie.effi.dto.TaskWorkUserDTO;
import com.ttjie.effi.dto.workMapDTO;
import com.ttjie.effi.pojo.TaskWorkPOJO;
import com.ttjie.effi.service.IEffiTaskJobService;
import com.ttjie.effi.service.IEffiTaskService;
import com.ttjie.effi.service.IEffiTaskUserService;
import com.ttjie.effi.service.IEffiTaskUserUploadService;
import com.ttjie.system.service.ISysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import com.ttjie.effi.controller.EffiTaskController;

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

    @Autowired
    private IEffiTaskJobService effiTaskJobService;

    @Autowired
    private IEffiTaskUserUploadService uploadService;

    /**
     * 查询任务列表
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTask effiTask)
    {
        startPage();
        List<TaskWorkPOJO> list = effiTaskService.selectBaseTaskList(effiTask); // 查询主任务
//        list.stream().forEach(d->{
//            d.setWorkMapDTOList(effiTaskJobService.selectTaskUserList(d.getTaskId()));
//        });
        for (TaskWorkPOJO task: list) {
            List<workMapDTO> jobList = effiTaskJobService.selectTaskUserList(task.getTaskId());
            for (workMapDTO workMapDTO:jobList ) {
                List<TaskWorkUserDTO> workUserDTOList = workMapDTO.getTaskWorkUserDTOList();
                for (TaskWorkUserDTO taskWorkUserDTO:workUserDTOList ) {
                    EffiTaskUserUpload upload = new EffiTaskUserUpload();
                    upload.setJobId(workMapDTO.getJobId());
                    upload.setUserId(taskWorkUserDTO.getUserId());
                    taskWorkUserDTO.setTaskUserUploadList(uploadService.selectEffiTaskUserUploadList(upload));
                }
            }
            task.setWorkMapDTOList(jobList);
        }
//        // 查询任务列表
//        List<TaskWorkPOJO> taskList = effiTaskService.selectEffiTaskList(effiTask);
//        // 查询子任务负责员工
//        // 查询子任务员工上传照片
//        for (TaskWorkPOJO task: taskList ) {
//            EffiTaskJob job = new EffiTaskJob();
//            job.setTaskId(task.getTaskId());
//            // 查询任务列表下的子任务列表
//            List<workMapDTO> workMapDTOList = task.getWorkMapDTOList();
//            for (workMapDTO workMapDTO: workMapDTOList) {
//                List<TaskWorkUserDTO> userList = workMapDTO.getTaskWorkUserDTOList();
//                for (TaskWorkUserDTO taskWorkUserDTO:userList ) {
//                    EffiTaskUserUpload upload = new EffiTaskUserUpload();
//                    upload.setJobId(workMapDTO.getJobId());
//                    upload.setUserId(taskWorkUserDTO.getUserId());
//                    taskWorkUserDTO.setTaskUserUploadList(uploadService.selectEffiTaskUserUploadList(upload));
//                }
//            }
//        }
        return getDataTable(list);
    }

    /**
     * 获取当前管理者用户列表
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryEmployee")
    public AjaxResult list(SysUser user)
    {
        // 如果不是管理员查询当前街道下所有员工、巡检员
//        LoginUser loginUser =  SecurityUtils.getLoginUser();
//        if(SecurityUtils.isAdmin(loginUser.getUserId())){
//            return AjaxResult.success();
//        }else{
            List<SysUser> userList = userService.getUsersInCurrentDeptExcludingManager();
           return AjaxResult.success(userList);
//        }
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
    @GetMapping("/queryOwnList")
    public TableDataInfo queryOwnList(EffiTaskUser taskUser)
    {
        return getDataTable(taskUserService.selectOwnTaskList(taskUser));
    }

    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryOwnUnFinshList/{userId}")
    public TableDataInfo queryOwnUnFinshList(@PathVariable("userId") Long userId)
    {
        return getDataTable(taskUserService.selectOwnUnFinshTaskList(userId));
    }

    /**
     * 查询巡检员任务数据
     * @param taskUser
     * @return
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryAllTask")
    public TableDataInfo queryAllTask(EffiTaskUser taskUser)
    {
        return getDataTable(taskUserService.selectAllUncheckTaskList(taskUser));
    }

    /**
     * 巡检列表：巡检员围栏内 status=3 待巡检任务
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryInspectList/{userId}")
    public TableDataInfo queryInspectList(@PathVariable("userId") Long userId)
    {
        return getDataTable(taskUserService.selectInspectList(userId));
    }

    /**
     * 待整改列表：当前员工被要求返工的任务（status=2）
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryReworkList/{userId}")
    public TableDataInfo queryReworkList(@PathVariable("userId") Long userId)
    {
        return getDataTable(taskUserService.selectReworkList(userId));
    }

    /**
     * 整改列表：巡检员发起的所有返工任务（status=2）
     */
    @PreAuthorize("@ss.hasPermi('effi:task:list')")
    @GetMapping("/queryAllReworkList/{userId}")
    public TableDataInfo queryAllReworkList(@PathVariable("userId") Long userId)
    {
        return getDataTable(taskUserService.selectAllReworkList(userId));
    }
}
