package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.dto.workMapDTO;

/**
 * 任务绑定工作Service接口
 * 
 * @author ttjie
 */
public interface IEffiTaskJobService 
{
    /**
     * 查询任务绑定工作
     * 
     * @param id 任务绑定工作主键
     * @return 任务绑定工作
     */
    public EffiTaskJob selectEffiTaskJobById(Long id);

    /**
     * 查询任务绑定工作列表
     * 
     * @param effiTaskJob 任务绑定工作
     * @return 任务绑定工作集合
     */
    public List<EffiTaskJob> selectEffiTaskJobList(EffiTaskJob effiTaskJob);

    /**
     * 新增任务绑定工作
     * 
     * @param effiTaskJob 任务绑定工作
     * @return 结果
     */
    public int insertEffiTaskJob(EffiTaskJob effiTaskJob);

    /**
     * 修改任务绑定工作
     * 
     * @param effiTaskJob 任务绑定工作
     * @return 结果
     */
    public int updateEffiTaskJob(EffiTaskJob effiTaskJob);

    /**
     * 批量删除任务绑定工作
     * 
     * @param ids 需要删除的任务绑定工作主键集合
     * @return 结果
     */
    public int deleteEffiTaskJobByIds(Long[] ids);

    /**
     * 删除任务绑定工作信息
     * 
     * @param id 任务绑定工作主键
     * @return 结果
     */
    public int deleteEffiTaskJobById(Long id);


    public int countUnfinshTask(String jobId);

    List<workMapDTO> selectTaskUserList(String taskId);
}
