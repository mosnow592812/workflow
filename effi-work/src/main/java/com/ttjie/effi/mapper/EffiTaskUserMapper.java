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
     * @param taskUser
     * @return
     */
    public List<EffiTaskUser> selectAllUncheckTaskList(EffiTaskUser taskUser);

    public List<EffiTaskUser> selectOwnTaskList(EffiTaskUser taskUser);

    /** 查询当前员工被要求返工的任务（status=0） */
    public List<EffiTaskUser> selectOwnUnFinshTaskList(Long userId);

    /** 查询当前员工被要求返工的任务（status=2） */
    public List<EffiTaskUser> selectReworkList(Long userId);

    /** 查询巡检员围栏内待巡检任务（status=3） */
    public List<EffiTaskUser> selectInspectList(Long userId);

    /** 查询巡检员发起的所有返工任务（status=2，按巡检员 inspector 筛选） */
    public List<EffiTaskUser> selectAllReworkList(Long userId);

    /** 开始工作：更新 start_time */
    public int startWork(EffiTaskUser effiTaskUser);

//    @org.apache.ibatis.annotations.Select("SELECT u.nick_name,u.user_id " +
//            "FROM sys_user u " +
//            "JOIN sys_dept d ON u.dept_id = d.dept_id " +
//            "WHERE d.dept_id = #{deptId} " +
//            "  AND u.nick_name != d.leader")
    @org.apache.ibatis.annotations.Select("select count(job_id) from effi_task_user where job_id=#{jobId} and status!=1")
    public int countFinshUserJob(String jobId);
}
