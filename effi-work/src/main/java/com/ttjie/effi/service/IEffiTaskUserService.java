package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTaskUser;

/**
 * 任务绑定员工Service接口
 *
 * @author ttjie
 */
public interface IEffiTaskUserService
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
     * 批量删除任务绑定员工
     *
     * @param jobIds 需要删除的任务绑定员工主键集合
     * @return 结果
     */
    public int deleteEffiTaskUserByJobIds(String[] jobIds);

    /**
     * 删除任务绑定员工信息
     *
     * @param jobId 任务绑定员工主键
     * @return 结果
     */
    public int deleteEffiTaskUserByJobId(String jobId);

    public List<EffiTaskUser> selectAllUncheckTaskList(EffiTaskUser taskUser);

    public List<EffiTaskUser> selectOwnTaskList(EffiTaskUser taskUser);

    public int updateTaskUser(EffiTaskUser taskUser);

    /** 查询当前员工被要求返工的任务（status=0） */
    public List<EffiTaskUser> selectOwnUnFinshTaskList(Long userId);

    /** 查询当前员工被要求返工的任务（status=2） */
    public List<EffiTaskUser> selectReworkList(Long userId);

    /** 查询巡检员围栏内 status=3 待巡检任务 */
    public List<EffiTaskUser> selectInspectList(Long userId);

    /** 查询巡检员发起的所有返工任务（status=2） */
    public List<EffiTaskUser> selectAllReworkList(Long userId);

    /** 开始工作：更新 start_time */
    public int startWork(EffiTaskUser effiTaskUser);
}
