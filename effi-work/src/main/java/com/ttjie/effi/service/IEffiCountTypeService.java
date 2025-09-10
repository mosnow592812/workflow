package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiCountType;

/**
 * 工种角度Service接口
 * 
 * @author ttjie
 */
public interface IEffiCountTypeService 
{
    /**
     * 查询工种角度
     * 
     * @param id 工种角度主键
     * @return 工种角度
     */
    public EffiCountType selectEffiCountTypeById(Long id);

    /**
     * 查询工种角度列表
     * 
     * @param effiCountType 工种角度
     * @return 工种角度集合
     */
    public List<EffiCountType> selectEffiCountTypeList(EffiCountType effiCountType);

    /**
     * 新增工种角度
     * 
     * @param effiCountType 工种角度
     * @return 结果
     */
    public int insertEffiCountType(EffiCountType effiCountType);

    /**
     * 修改工种角度
     * 
     * @param effiCountType 工种角度
     * @return 结果
     */
    public int updateEffiCountType(EffiCountType effiCountType);

    /**
     * 批量删除工种角度
     * 
     * @param ids 需要删除的工种角度主键集合
     * @return 结果
     */
    public int deleteEffiCountTypeByIds(Long[] ids);

    /**
     * 删除工种角度信息
     * 
     * @param id 工种角度主键
     * @return 结果
     */
    public int deleteEffiCountTypeById(Long id);



}
