package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiCleanWork;

/**
 * 保洁工作数据Service接口
 * 
 * @author ttjie
 */
public interface IEffiCleanWorkService 
{
    /**
     * 查询保洁工作数据
     * 
     * @param id 保洁工作数据主键
     * @return 保洁工作数据
     */
    public EffiCleanWork selectEffiCleanWorkById(String id);

    /**
     * 查询保洁工作数据列表
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 保洁工作数据集合
     */
    public List<EffiCleanWork> selectEffiCleanWorkList(EffiCleanWork effiCleanWork);

    /**
     * 新增保洁工作数据
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 结果
     */
    public int insertEffiCleanWork(EffiCleanWork effiCleanWork);

    /**
     * 修改保洁工作数据
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 结果
     */
    public int updateEffiCleanWork(EffiCleanWork effiCleanWork);

    /**
     * 批量删除保洁工作数据
     * 
     * @param ids 需要删除的保洁工作数据主键集合
     * @return 结果
     */
    public int deleteEffiCleanWorkByIds(String[] ids);

    /**
     * 删除保洁工作数据信息
     * 
     * @param id 保洁工作数据主键
     * @return 结果
     */
    public int deleteEffiCleanWorkById(String id);

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    List<java.util.Map<String, Object>> fetchDict(String table, Object... args);

}
