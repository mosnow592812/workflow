package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkWorkTaskNormMapper;
import com.ruoyi.workflow.domain.WkWorkTaskNorm;
import com.ruoyi.workflow.service.IWkWorkTaskNormService;

/**
 * 任务指标结果Service业务层处理
 * 
 * @author ruoyi
 */
public class WkWorkTaskNormServiceImpl implements IWkWorkTaskNormService
{
    @Autowired
    protected WkWorkTaskNormMapper wkWorkTaskNormMapper;

    /**
     * 查询任务指标结果
     * 
     * @param id 任务指标结果主键
     * @return 任务指标结果
     */
    @Override
    public WkWorkTaskNorm selectWkWorkTaskNormById(Long id)
    {
        return wkWorkTaskNormMapper.selectWkWorkTaskNormById(id);
    }

    /**
     * 查询任务指标结果列表
     * 
     * @param wkWorkTaskNorm 任务指标结果
     * @return 任务指标结果
     */
    @Override
    public List<WkWorkTaskNorm> selectWkWorkTaskNormList(WkWorkTaskNorm wkWorkTaskNorm)
    {
        return wkWorkTaskNormMapper.selectWkWorkTaskNormList(wkWorkTaskNorm);
    }

    /**
     * 新增任务指标结果
     * 
     * @param wkWorkTaskNorm 任务指标结果
     * @return 结果
     */
    @Override
    public int insertWkWorkTaskNorm(WkWorkTaskNorm wkWorkTaskNorm)
    {
        wkWorkTaskNorm.setCreateTime(DateUtils.getNowDate());
        return wkWorkTaskNormMapper.insertWkWorkTaskNorm(wkWorkTaskNorm);
    }

    /**
     * 修改任务指标结果
     * 
     * @param wkWorkTaskNorm 任务指标结果
     * @return 结果
     */
    @Override
    public int updateWkWorkTaskNorm(WkWorkTaskNorm wkWorkTaskNorm)
    {
        wkWorkTaskNorm.setUpdateTime(DateUtils.getNowDate());
        return wkWorkTaskNormMapper.updateWkWorkTaskNorm(wkWorkTaskNorm);
    }

    /**
     * 批量删除任务指标结果
     * 
     * @param ids 需要删除的任务指标结果主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkTaskNormByIds(Long[] ids)
    {
        return wkWorkTaskNormMapper.deleteWkWorkTaskNormByIds(ids);
    }

    /**
     * 删除任务指标结果信息
     * 
     * @param id 任务指标结果主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkTaskNormById(Long id)
    {
        return wkWorkTaskNormMapper.deleteWkWorkTaskNormById(id);
    }

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("wk_work_task")) {
            return wkWorkTaskNormMapper.fetchwk_work_taskDict();
        }
        return null;
    }

}
