package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkWorkNormMapper;
import com.ruoyi.workflow.domain.WkWorkNorm;
import com.ruoyi.workflow.service.IWkWorkNormService;

/**
 * 工作指标Service业务层处理
 * 
 * @author ruoyi
 */
@Service
public class WkWorkNormServiceImpl implements IWkWorkNormService 
{
    @Autowired
    private WkWorkNormMapper wkWorkNormMapper;

    /**
     * 查询工作指标
     * 
     * @param id 工作指标主键
     * @return 工作指标
     */
    @Override
    public WkWorkNorm selectWkWorkNormById(Long id)
    {
        return wkWorkNormMapper.selectWkWorkNormById(id);
    }

    /**
     * 查询工作指标列表
     * 
     * @param wkWorkNorm 工作指标
     * @return 工作指标
     */
    @Override
    public List<WkWorkNorm> selectWkWorkNormList(WkWorkNorm wkWorkNorm)
    {
        return wkWorkNormMapper.selectWkWorkNormList(wkWorkNorm);
    }

    /**
     * 新增工作指标
     * 
     * @param wkWorkNorm 工作指标
     * @return 结果
     */
    @Override
    public int insertWkWorkNorm(WkWorkNorm wkWorkNorm)
    {
        wkWorkNorm.setCreateTime(DateUtils.getNowDate());
        return wkWorkNormMapper.insertWkWorkNorm(wkWorkNorm);
    }

    /**
     * 修改工作指标
     * 
     * @param wkWorkNorm 工作指标
     * @return 结果
     */
    @Override
    public int updateWkWorkNorm(WkWorkNorm wkWorkNorm)
    {
        wkWorkNorm.setUpdateTime(DateUtils.getNowDate());
        return wkWorkNormMapper.updateWkWorkNorm(wkWorkNorm);
    }

    /**
     * 批量删除工作指标
     * 
     * @param ids 需要删除的工作指标主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkNormByIds(Long[] ids)
    {
        return wkWorkNormMapper.deleteWkWorkNormByIds(ids);
    }

    /**
     * 删除工作指标信息
     * 
     * @param id 工作指标主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkNormById(Long id)
    {
        return wkWorkNormMapper.deleteWkWorkNormById(id);
    }

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("wk_work")) {
            return wkWorkNormMapper.fetchwk_workDict();
        }
        return null;
    }

}
