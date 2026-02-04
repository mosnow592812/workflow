package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTaskUser;

/**
 * 任务绑定员工Mapper接口
 * 
 * @author ttjie
 */
public interface EffiTaskUserMapper 
{
    /**
     * 查询任务绑定员工
     * 
     * @param jobId 任务绑定员工主键
     * @return 任务绑定员工
     */
    public EffiTaskUser selectEffiTaskUserByJobId(String jobId);

    /**
     * 查询任务绑定员工列表
     * 
     * @param effiTaskUser 任务绑定员工
     * @return 任务绑定员工集合
     */
    public List<EffiTaskUser> selectEffiTaskUserList(EffiTaskUser effiTaskUser);

    /**
     * 新增任务绑定员工
     * 
     * @param effiTaskUser 任务绑定员工
     * @return 结果
     */
    public int insertEffiTaskUser(EffiTaskUser effiTaskUser);

    /**
     * 修改任务绑定员工
     * 
     * @param effiTaskUser 任务绑定员工
     * @return 结果
     */
    public int updateEffiTaskUser(EffiTaskUser effiTaskUser);

    /**
     * 删除任务绑定员工
     * 
     * @param jobId 任务绑定员工主键
     * @return 结果
     */
    public int deleteEffiTaskUserByJobId(String jobId);

    /**
     * 批量删除任务绑定员工
     * 
     * @param jobIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTaskUserByJobIds(String[] jobIds);

    /**
     * 批量插入
     * @param taskUserList
     * @return
     */
    public int batchInsert(List<EffiTaskUser> taskUserList);

    /**
     * 查询巡检员任务列表
     * @param userId
     * @return
     */
    public List<EffiTaskUser> selectAllUncheckTaskList(Long userId);

    public List<EffiTaskUser> selectOwnTaskList(Long userId);


}
