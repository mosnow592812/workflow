package com.ttjie.effi.service.impl;

import java.util.List;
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
        return effiTaskUserMapper.updateEffiTaskUser(effiTaskUser);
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
    public List<EffiTaskUser> selectAllUncheckTaskList(Long userId) {
        return effiTaskUserMapper.selectAllUncheckTaskList(userId);
    }

    @Override
    public List<EffiTaskUser> selectOwnTaskList(Long userId) {
        return effiTaskUserMapper.selectOwnTaskList(userId);
    }


}
