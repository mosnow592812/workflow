package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiType;

/**
 * 工种类型Service接口
 * 
 * @author ttjie
 */
public interface IEffiTypeService 
{
    /**
     * 查询工种类型
     * 
     * @param id 工种类型主键
     * @return 工种类型
     */
    public EffiType selectEffiTypeById(Long id);

    /**
     * 查询工种类型列表
     * 
     * @param effiType 工种类型
     * @return 工种类型集合
     */
    public List<EffiType> selectEffiTypeList(EffiType effiType);

    /**
     * 新增工种类型
     * 
     * @param effiType 工种类型
     * @return 结果
     */
    public int insertEffiType(EffiType effiType);

    /**
     * 修改工种类型
     * 
     * @param effiType 工种类型
     * @return 结果
     */
    public int updateEffiType(EffiType effiType);

    /**
     * 批量删除工种类型
     * 
     * @param ids 需要删除的工种类型主键集合
     * @return 结果
     */
    public int deleteEffiTypeByIds(Long[] ids);

    /**
     * 删除工种类型信息
     * 
     * @param id 工种类型主键
     * @return 结果
     */
    public int deleteEffiTypeById(Long id);



}
