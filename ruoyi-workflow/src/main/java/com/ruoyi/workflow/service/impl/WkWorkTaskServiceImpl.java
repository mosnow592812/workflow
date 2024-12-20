package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkWorkTaskMapper;
import com.ruoyi.workflow.domain.WkWorkTask;
import com.ruoyi.workflow.service.IWkWorkTaskService;

/**
 * 工作任务Service业务层处理
 * 
 * @author ruoyi
 */
public class WkWorkTaskServiceImpl implements IWkWorkTaskService
{
    @Autowired
    protected WkWorkTaskMapper wkWorkTaskMapper;

    /**
     * 查询工作任务
     * 
     * @param id 工作任务主键
     * @return 工作任务
     */
    @Override
    public WkWorkTask selectWkWorkTaskById(Long id)
    {
        return wkWorkTaskMapper.selectWkWorkTaskById(id);
    }

    /**
     * 查询工作任务列表
     * 
     * @param wkWorkTask 工作任务
     * @return 工作任务
     */
    @Override
    public List<WkWorkTask> selectWkWorkTaskList(WkWorkTask wkWorkTask)
    {
        return wkWorkTaskMapper.selectWkWorkTaskList(wkWorkTask);
    }

    /**
     * 新增工作任务
     * 
     * @param wkWorkTask 工作任务
     * @return 结果
     */
    @Override
    public int insertWkWorkTask(WkWorkTask wkWorkTask)
    {
        wkWorkTask.setCreateTime(DateUtils.getNowDate());
        return wkWorkTaskMapper.insertWkWorkTask(wkWorkTask);
    }

    /**
     * 修改工作任务
     * 
     * @param wkWorkTask 工作任务
     * @return 结果
     */
    @Override
    public int updateWkWorkTask(WkWorkTask wkWorkTask)
    {
        wkWorkTask.setUpdateTime(DateUtils.getNowDate());
        return wkWorkTaskMapper.updateWkWorkTask(wkWorkTask);
    }

    /**
     * 批量删除工作任务
     * 
     * @param ids 需要删除的工作任务主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkTaskByIds(Long[] ids)
    {
        return wkWorkTaskMapper.deleteWkWorkTaskByIds(ids);
    }

    /**
     * 删除工作任务信息
     * 
     * @param id 工作任务主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkTaskById(Long id)
    {
        return wkWorkTaskMapper.deleteWkWorkTaskById(id);
    }

                
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("wk_work")) {
            return wkWorkTaskMapper.fetchwk_workDict();
        }
        else if(table.equals("sys_user")) {
            return wkWorkTaskMapper.fetchsys_userDict();
        }
        return null;
    }

}
