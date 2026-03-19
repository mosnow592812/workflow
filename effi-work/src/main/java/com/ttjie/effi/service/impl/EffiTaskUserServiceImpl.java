package com.ttjie.effi.service.impl;

import java.util.List;

import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.domain.EffiTaskUserUpload;
import com.ttjie.effi.mapper.EffiTaskJobMapper;
import com.ttjie.effi.mapper.EffiTaskMapper;
import com.ttjie.effi.mapper.EffiTaskUserUploadMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTaskUserMapper;
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.service.IEffiTaskUserService;

/**
 * 任务绑定员工Service业务层处理
 *
 * @author ttjie
 */
public class EffiTaskUserServiceImpl implements IEffiTaskUserService
{
    @Autowired
    protected EffiTaskUserMapper effiTaskUserMapper;

    @Autowired
    protected EffiTaskUserUploadMapper taskUserUploadMapper;

    @Autowired
    protected EffiTaskMapper taskMapper;

    @Autowired
    protected EffiTaskJobMapper taskJobMapper;

    /**
     * 查询任务绑定员工
     *
     * @param jobId 任务绑定员工主键
     * @return 任务绑定员工
     */
    @Override
    public EffiTaskUser selectEffiTaskUserByJobId(String jobId)
    {
        return effiTaskUserMapper.selectEffiTaskUserByJobId(jobId);
    }

    /**
     * 查询任务绑定员工列表
     *
     * @param effiTaskUser 任务绑定员工
     * @return 任务绑定员工
     */
    @Override
    public List<EffiTaskUser> selectEffiTaskUserList(EffiTaskUser effiTaskUser)
    {
        return effiTaskUserMapper.selectEffiTaskUserList(effiTaskUser);
    }

    /**
     * 新增任务绑定员工
     *
     * @param effiTaskUser 任务绑定员工
     * @return 结果
     */
    @Override
    public int insertEffiTaskUser(EffiTaskUser effiTaskUser)
    {
        return effiTaskUserMapper.insertEffiTaskUser(effiTaskUser);
    }

    /**
     * 修改任务绑定员工
     *
     * @param effiTaskUser 任务绑定员工
     * @return 结果
     */
    @Override
    public int updateEffiTaskUser(EffiTaskUser effiTaskUser)
    {
        int count = effiTaskUserMapper.updateEffiTaskUser(effiTaskUser);
        if(effiTaskUser.getStatus() == 1){ // 审核成功 查询当前子任务分配的员工是否都已审核通过
            EffiTaskJob effiTaskJob = taskJobMapper.selectTaskJobOneByJobId(effiTaskUser.getJobId());
            if(effiTaskJob == null){
                throw new RuntimeException("子任务与主任务关联关系不存在");
            }
            String taskId = effiTaskJob.getTaskId();
            System.out.println("effiTaskJob============>"+effiTaskJob.toString());
            int unFinshCount = taskJobMapper.countTaskJobUnfinsh(taskId);
            if(unFinshCount == 0){ // 全都完成
                EffiTask task = new EffiTask();
                task.setTaskId(taskId);
                task.setStatus(1);
                taskMapper.updateEffiTask(task);
            }
        }
        return count;
    }

    /**
     * 批量删除任务绑定员工
     *
     * @param jobIds 需要删除的任务绑定员工主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskUserByJobIds(String[] jobIds)
    {
        return effiTaskUserMapper.deleteEffiTaskUserByJobIds(jobIds);
    }

    /**
     * 删除任务绑定员工信息
     *
     * @param jobId 任务绑定员工主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskUserByJobId(String jobId)
    {
        return effiTaskUserMapper.deleteEffiTaskUserByJobId(jobId);
    }

    @Override
    public List<EffiTaskUser> selectAllUncheckTaskList(EffiTaskUser taskUser) {
        return effiTaskUserMapper.selectAllUncheckTaskList(taskUser);
    }

    @Override
    public List<EffiTaskUser> selectOwnTaskList(EffiTaskUser taskUser) {
        return effiTaskUserMapper.selectOwnTaskList(taskUser);
    }

    @Override
    public int updateTaskUser(EffiTaskUser taskUser) {
        // 批量插入照片
        System.out.println("0101010101010100101010101");
        // 更新用户任务状态
        taskUser.setStatus(1);
//        effiTaskUserMapper.updateEffiTaskUser(taskUser);
//        effiTaskUserMapper.selectEffiTaskUserList()
        // 查询主任务下是否还有未审核任务，没有，更新主任务为已完成
//        List<EffiTaskUserUpload> taskUserUploadList = taskUser.getEffiTaskUserUploadList();
//        int count = 0;
//        for (int i=0;i<taskUserUploadList.size();i++) {
//            count += taskUserUploadMapper.insertEffiTaskUserUpload(taskUserUploadList.get(i));
//        }
//        if(taskUserUploadList.size() == count){
//            taskUser.setStatus(3);
//            return effiTaskUserMapper.updateEffiTaskUser(taskUser);
//        }
        return 0;
    }

    @Override
    public List<EffiTaskUser> selectOwnUnFinshTaskList(Long userId) {
        return effiTaskUserMapper.selectOwnUnFinshTaskList(userId);
    }

    @Override
    public List<EffiTaskUser> selectReworkList(Long userId) {
        return effiTaskUserMapper.selectReworkList(userId);
    }

    @Override
    public List<EffiTaskUser> selectInspectList(Long userId) {
        return effiTaskUserMapper.selectInspectList(userId);
    }

    @Override
    public List<EffiTaskUser> selectAllReworkList(Long userId) {
        return effiTaskUserMapper.selectAllReworkList(userId);
    }

    @Override
    public int startWork(EffiTaskUser effiTaskUser) {
        return effiTaskUserMapper.startWork(effiTaskUser);
    }
}
