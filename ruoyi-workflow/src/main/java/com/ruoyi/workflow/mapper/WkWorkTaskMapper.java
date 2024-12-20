package com.ruoyi.workflow.mapper;

import java.util.List;
import com.ruoyi.workflow.domain.WkWorkTask;

/**
 * 工作任务Mapper接口
 * 
 * @author ruoyi
 */
public interface WkWorkTaskMapper 
{
    /**
     * 查询工作任务
     * 
     * @param id 工作任务主键
     * @return 工作任务
     */
    public WkWorkTask selectWkWorkTaskById(Long id);

    /**
     * 查询工作任务列表
     * 
     * @param wkWorkTask 工作任务
     * @return 工作任务集合
     */
    public List<WkWorkTask> selectWkWorkTaskList(WkWorkTask wkWorkTask);

    /**
     * 新增工作任务
     * 
     * @param wkWorkTask 工作任务
     * @return 结果
     */
    public int insertWkWorkTask(WkWorkTask wkWorkTask);

    /**
     * 修改工作任务
     * 
     * @param wkWorkTask 工作任务
     * @return 结果
     */
    public int updateWkWorkTask(WkWorkTask wkWorkTask);

    /**
     * 删除工作任务
     * 
     * @param id 工作任务主键
     * @return 结果
     */
    public int deleteWkWorkTaskById(Long id);

    /**
     * 批量删除工作任务
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteWkWorkTaskByIds(Long[] ids);
                
    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select id, title from wk_work where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetchwk_workDict();

    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select user_id, nick_name from sys_user where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetchsys_userDict();
}
