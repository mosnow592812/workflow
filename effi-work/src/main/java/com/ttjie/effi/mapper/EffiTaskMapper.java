package com.ttjie.effi.mapper;

import java.util.List;

import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.effi.domain.EffiTask;
import com.ttjie.effi.pojo.TaskWorkPOJO;
import io.lettuce.core.dynamic.annotation.Param;

/**
 * 任务Mapper接口
 * 
 * @author ttjie
 */
public interface EffiTaskMapper 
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
//    public List<EffiTask> selectEffiTaskList(EffiTask effiTask);
    public List<TaskWorkPOJO> selectEffiTaskList(EffiTask effiTask);

    public  List<TaskWorkPOJO> selectBaseTaskList(EffiTask effiTask);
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
     * 删除任务
     * 
     * @param taskId 任务主键
     * @return 结果
     */
    public int deleteEffiTaskByTaskId(String taskId);

    /**
     * 批量删除任务
     * 
     * @param taskIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTaskByTaskIds(String[] taskIds);
            /**
    * 获取表字典数据 可能要添加数据权限？
    * @return
    */
    @org.apache.ibatis.annotations.Select("select id, title from effi_space where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    List<java.util.Map<String, Object>> fetcheffi_spaceDict();


    @org.apache.ibatis.annotations.Select("SELECT u.nick_name,u.user_id " +
                "FROM sys_user u " +
                "JOIN sys_dept d ON u.dept_id = d.dept_id " +
                "WHERE d.dept_id = #{deptId} " +
                "  AND u.nick_name != d.leader")
    List<SysUser> selectUsersInDeptExcludingManager(@Param("deptId") Long deptId);
}
