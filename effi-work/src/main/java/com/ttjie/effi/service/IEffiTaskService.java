package com.ttjie.effi.service;

import java.util.List;

import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.dto.EffiTaskWorkDTO;
import com.ttjie.effi.pojo.TaskWorkPOJO;

/**
 * 任务Service接口
 *
 * @author ttjie
 */
public interface IEffiTaskService
{
    /**
     * 查询任务
     *
     * @param taskId 任务主键
     * @return 任务
     */
    public TaskWorkPOJO selectEffiTaskByTaskId(String taskId);

    /**
     * 查询任务列表
     *
     * @param effiTask 任务
     * @return 任务集合
     */
    public List<TaskWorkPOJO> selectEffiTaskList(EffiTask effiTask);

    public List<TaskWorkPOJO> selectBaseTaskList(EffiTask effiTask);

    /**
     * 新增任务
     *
     * @param effiTask 任务
     * @return 结果
     */
    public int insertEffiTask(EffiTask effiTask);

    /**
     * 修改任务
     *
     * @param effiTask 任务
     * @return 结果
     */
    public int updateEffiTask(EffiTask effiTask);

    /**
     * 批量删除任务
     *
     * @param taskIds 需要删除的任务主键集合
     * @return 结果
     */
    public int deleteEffiTaskByTaskIds(String[] taskIds);

    /**
     * 删除任务信息
     *
     * @param taskId 任务主键
     * @return 结果
     */
    public int deleteEffiTaskByTaskId(String taskId);


    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    List<java.util.Map<String, Object>> fetchDict(String table, Object... args);


    List<SysUser> getUsersInCurrentDeptExcludingManager();

    /**
     * 新增任务
     *
     * @param taskWorkDTO 任务
     * @return 结果
     */
    public int insertTaskWork(EffiTaskWorkDTO taskWorkDTO);

    /**
     * 更新任务
     * @param taskWorkDTO
     * @return
     */
    public int updateTaskWork(EffiTaskWorkDTO taskWorkDTO);
}
