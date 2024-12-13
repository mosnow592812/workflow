package com.ruoyi.workflow.service;

import java.util.List;
import com.ruoyi.workflow.domain.WkWorkNorm;

/**
 * 工作指标Service接口
 * 
 * @author ruoyi
 */
public interface IWkWorkNormService 
{
    /**
     * 查询工作指标
     * 
     * @param id 工作指标主键
     * @return 工作指标
     */
    public WkWorkNorm selectWkWorkNormById(Long id);

    /**
     * 查询工作指标列表
     * 
     * @param wkWorkNorm 工作指标
     * @return 工作指标集合
     */
    public List<WkWorkNorm> selectWkWorkNormList(WkWorkNorm wkWorkNorm);

    /**
     * 新增工作指标
     * 
     * @param wkWorkNorm 工作指标
     * @return 结果
     */
    public int insertWkWorkNorm(WkWorkNorm wkWorkNorm);

    /**
     * 修改工作指标
     * 
     * @param wkWorkNorm 工作指标
     * @return 结果
     */
    public int updateWkWorkNorm(WkWorkNorm wkWorkNorm);

    /**
     * 批量删除工作指标
     * 
     * @param ids 需要删除的工作指标主键集合
     * @return 结果
     */
    public int deleteWkWorkNormByIds(Long[] ids);

    /**
     * 删除工作指标信息
     * 
     * @param id 工作指标主键
     * @return 结果
     */
    public int deleteWkWorkNormById(Long id);

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args);

}
