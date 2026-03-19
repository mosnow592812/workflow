package com.ttjie.effi.service.impl;

import java.util.List;

import com.ttjie.effi.dto.workMapDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTaskJobMapper;
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.service.IEffiTaskJobService;

/**
 * 任务绑定工作Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTaskJobServiceImpl implements IEffiTaskJobService
{
    @Autowired
    protected EffiTaskJobMapper effiTaskJobMapper;

    /**
     * 查询任务绑定工作
     * 
     * @param id 任务绑定工作主键
     * @return 任务绑定工作
     */
    @Override
    public EffiTaskJob selectEffiTaskJobById(Long id)
    {
        return effiTaskJobMapper.selectEffiTaskJobById(id);
    }

    /**
     * 查询任务绑定工作列表
     * 
     * @param effiTaskJob 任务绑定工作
     * @return 任务绑定工作
     */
    @Override
    public List<EffiTaskJob> selectEffiTaskJobList(EffiTaskJob effiTaskJob)
    {
        return effiTaskJobMapper.selectEffiTaskJobList(effiTaskJob);
    }

    /**
     * 新增任务绑定工作
     * 
     * @param effiTaskJob 任务绑定工作
     * @return 结果
     */
    @Override
    public int insertEffiTaskJob(EffiTaskJob effiTaskJob)
    {
        return effiTaskJobMapper.insertEffiTaskJob(effiTaskJob);
    }

    /**
     * 修改任务绑定工作
     * 
     * @param effiTaskJob 任务绑定工作
     * @return 结果
     */
    @Override
    public int updateEffiTaskJob(EffiTaskJob effiTaskJob)
    {
        return effiTaskJobMapper.updateEffiTaskJob(effiTaskJob);
    }

    /**
     * 批量删除任务绑定工作
     * 
     * @param ids 需要删除的任务绑定工作主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskJobByIds(Long[] ids)
    {
        return effiTaskJobMapper.deleteEffiTaskJobByIds(ids);
    }

    /**
     * 删除任务绑定工作信息
     * 
     * @param id 任务绑定工作主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskJobById(Long id)
    {
        return effiTaskJobMapper.deleteEffiTaskJobById(id);
    }

    @Override
    public int countUnfinshTask(String jobId) {
        return effiTaskJobMapper.countUnfinshTask(jobId);
    }

    @Override
    public List<workMapDTO> selectTaskUserList(String taskId) { return effiTaskJobMapper.selectTaskUserList(taskId); }


}
