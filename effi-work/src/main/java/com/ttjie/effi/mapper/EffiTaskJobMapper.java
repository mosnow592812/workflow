package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTaskJob;
import com.ttjie.effi.dto.workMapDTO;

/**
 * 任务绑定工作Mapper接口
 * 
 * @author ttjie
 */
public interface EffiTaskJobMapper 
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
     * 删除任务绑定工作
     * 
     * @param id 任务绑定工作主键
     * @return 结果
     */
    public int deleteEffiTaskJobById(Long id);

    /**
     * 批量删除任务绑定工作
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTaskJobByIds(Long[] ids);

    /**
     * 批量插入
     * @param taskJobList
     * @return
     */
    public int batchInsert(List<EffiTaskJob> taskJobList);

    /**
     * 查询未完成任务数量
     * @param jobId
     * @return
     */
    int countUnfinshTask(String jobId);

    List<workMapDTO> selectTaskUserList(String taskId);

    EffiTaskJob selectTaskJobOneByJobId(String jobId);

    @org.apache.ibatis.annotations.Select("select count(u.user_id) from" +
            " effi_task_user u left join effi_task_job j on u.job_id=j.job_id" +
            " where j.task_id=#{taskId} and u.status != 1")
    int countTaskJobUnfinsh(String taskId);
}
