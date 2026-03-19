package com.ttjie.effi.service.impl;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.common.utils.DateUtils;
import com.ttjie.common.utils.SecurityUtils;
import com.ttjie.common.utils.uuid.UUID;
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.dto.EffiTaskWorkDTO;
import com.ttjie.effi.dto.workMapDTO;
import com.ttjie.effi.mapper.EffiTaskJobMapper;
import com.ttjie.effi.mapper.EffiTaskUserMapper;
import com.ttjie.effi.mapper.EffiTaskUserUploadMapper;
import com.ttjie.effi.pojo.TaskWorkPOJO;
import org.springframework.beans.factory.annotation.Autowired;
import com.ttjie.effi.mapper.EffiTaskMapper;
import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.service.IEffiTaskService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 任务Service业务层处理
 *
 * @author ttjie
 */
public class EffiTaskServiceImpl implements IEffiTaskService
{
    @Autowired
    protected EffiTaskMapper effiTaskMapper;
    @Autowired
    protected EffiTaskJobMapper effiTaskJobMapper;
    @Autowired
    protected EffiTaskUserMapper effiTaskUserMapper;
    @Autowired
    protected EffiTaskUserUploadMapper taskUserUploadMapper;

    /**
     * 查询任务
     *
     * @param taskId 任务主键
     * @return 任务
     */
    @Override
    public TaskWorkPOJO selectEffiTaskByTaskId(String taskId)
    {
        return effiTaskMapper.selectEffiTaskByTaskId(taskId);
    }

    /**
     * 查询任务列表
     *
     * @param effiTask 任务
     * @return 任务
     */
    @Override
    public List<TaskWorkPOJO> selectEffiTaskList(EffiTask effiTask)
    {
        return effiTaskMapper.selectEffiTaskList(effiTask);
    }

    @Override
    public List<TaskWorkPOJO> selectBaseTaskList(EffiTask effiTask) {
        return effiTaskMapper.selectBaseTaskList(effiTask);
    }

    /**
     * 新增任务
     *
     * @param effiTask 任务
     * @return 结果
     */
    @Override
    public int insertEffiTask(EffiTask effiTask)
    {
        effiTask.setCreateTime(DateUtils.getNowDate());
        return effiTaskMapper.insertEffiTask(effiTask);
    }

    /**
     * 修改任务
     *
     * @param effiTask 任务
     * @return 结果
     */
    @Override
    public int updateEffiTask(EffiTask effiTask)
    {
        effiTask.setUpdateTime(DateUtils.getNowDate());
        return effiTaskMapper.updateEffiTask(effiTask);
    }

    /**
     * 批量删除任务
     *
     * @param taskIds 需要删除的任务主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskByTaskIds(String[] taskIds)
    {
        return effiTaskMapper.deleteEffiTaskByTaskIds(taskIds);
    }

    /**
     * 删除任务信息
     *
     * @param taskId 任务主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskByTaskId(String taskId)
    {
        return effiTaskMapper.deleteEffiTaskByTaskId(taskId);
    }


    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("effi_space")) {
            return effiTaskMapper.fetcheffi_spaceDict();
        }
        return null;
    }

    public List<SysUser> getUsersInCurrentDeptExcludingManager() {
        Long currentUserDeptId = SecurityUtils.getLoginUser().getUser().getDeptId();
        return effiTaskMapper.selectUsersInDeptExcludingManager(currentUserDeptId);
    }

    @Override
    @Transactional
    public int insertTaskWork(EffiTaskWorkDTO taskWorkDTO) {
        List<workMapDTO> workMap = taskWorkDTO.getWorkMap();
        // 处理workMap数据  数据结构[{jobName:'捡垃圾',user:[{userId:1,nickName:'张三'}]}]
        // effi_task【taskWorkDTO除了workMap其他的数据】 储存主体任务；
        // effi_task_job 储存主体任务ID，工作ID；task_id,job_id
        // effi_task_user 储存工作ID、员工ID、当前工作状态
        // 未知【task_id,job_id】
        Date startTime = taskWorkDTO.getStartTime();// 开始时间
        Date endTime = taskWorkDTO.getEndTime(); // 结束时间
        String taskId = UUID.fastUUID().toString().replaceAll("-","");
        String loginUser = SecurityUtils.getLoginUser().getUsername();
        EffiTask task = new EffiTask();
        task.setTaskId(taskId);
        task.setTaskName(taskWorkDTO.getTaskName());
        task.setTaskSpaceId(taskWorkDTO.getTaskSpaceId());
        task.setStartTime(taskWorkDTO.getStartTime());
        task.setEndTime(taskWorkDTO.getEndTime());
        task.setCreateBy(loginUser);
        int count = effiTaskMapper.insertEffiTask(task);// 添加主任务
        List<EffiTaskJob> taskJobList = new ArrayList<>();
        for (int i=0;i<workMap.size();i++){
            String jobId = UUID.fastUUID().toString().replaceAll("-","");
            String jobName = workMap.get(i).getJobName();
            List<SysUser> userList = workMap.get(i).getUserList();
            System.out.println("jobId => " + jobId);
            for (int j = 0; j < userList.size() ; j++) {
                SysUser user = userList.get(j);
                EffiTaskUser taskUser = new EffiTaskUser();// 员工任务表
                taskUser.setJobId(jobId);
                taskUser.setUserId(user.getUserId());
                taskUser.setStartTime(startTime);
                taskUser.setEndTime(endTime);
                effiTaskUserMapper.insertEffiTaskUser(taskUser);
            }
            effiTaskJobMapper.insertEffiTaskJob(new EffiTaskJob(taskId,jobId,jobName));// 主任务、子任务关联表
        }
        return count;
    }

    @Override
    public int updateTaskWork(EffiTaskWorkDTO taskWorkDTO) {
        return 0;
    }
}
