package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiSpace;

/**
 * 工作场地Service接口
 * 
 * @author ttjie
 */
public interface IEffiSpaceService 
{
    /**
     * 查询工作场地
     * 
     * @param id 工作场地主键
     * @return 工作场地
     */
    public EffiSpace selectEffiSpaceById(Long id);

    /**
     * 查询工作场地列表
     * 
     * @param effiSpace 工作场地
     * @return 工作场地集合
     */
    public List<EffiSpace> selectEffiSpaceList(EffiSpace effiSpace);

    /**
     * 新增工作场地
     * 
     * @param effiSpace 工作场地
     * @return 结果
     */
    public int insertEffiSpace(EffiSpace effiSpace);

    /**
     * 修改工作场地
     * 
     * @param effiSpace 工作场地
     * @return 结果
     */
    public int updateEffiSpace(EffiSpace effiSpace);

    /**
     * 批量删除工作场地
     * 
     * @param ids 需要删除的工作场地主键集合
     * @return 结果
     */
    public int deleteEffiSpaceByIds(Long[] ids);

    /**
     * 删除工作场地信息
     * 
     * @param id 工作场地主键
     * @return 结果
     */
    public int deleteEffiSpaceById(Long id);

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args);

}
