package com.ruoyi.workflow.service;

import java.util.List;
import com.ruoyi.workflow.domain.WkWorkTask;

/**
 * 工作任务Service接口
 * 
 * @author ruoyi
 */
public interface IWkWorkTaskService 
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
     * 批量删除工作任务
     * 
     * @param ids 需要删除的工作任务主键集合
     * @return 结果
     */
    public int deleteWkWorkTaskByIds(Long[] ids);

    /**
     * 删除工作任务信息
     * 
     * @param id 工作任务主键
     * @return 结果
     */
    public int deleteWkWorkTaskById(Long id);

                
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args);

}
