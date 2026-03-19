package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTypeRelation;

/**
 * 工种关联关系Service接口
 * 
 * @author ttjie
 * @date 2026-02-13
 */
public interface IEffiTypeRelationService 
{
    /**
     * 查询工种关联关系
     * 
     * @param id 工种关联关系主键
     * @return 工种关联关系
     */
    public EffiTypeRelation selectEffiTypeRelationById(Long id);

    /**
     * 查询工种关联关系列表
     * 
     * @param effiTypeRelation 工种关联关系
     * @return 工种关联关系集合
     */
    public List<EffiTypeRelation> selectEffiTypeRelationList(EffiTypeRelation effiTypeRelation);

    /**
     * 新增工种关联关系
     * 
     * @param effiTypeRelation 工种关联关系
     * @return 结果
     */
    public int insertEffiTypeRelation(EffiTypeRelation effiTypeRelation);

    /**
     * 修改工种关联关系
     * 
     * @param effiTypeRelation 工种关联关系
     * @return 结果
     */
    public int updateEffiTypeRelation(EffiTypeRelation effiTypeRelation);

    /**
     * 批量删除工种关联关系
     * 
     * @param ids 需要删除的工种关联关系主键集合
     * @return 结果
     */
    public int deleteEffiTypeRelationByIds(Long[] ids);

    /**
     * 删除工种关联关系信息
     * 
     * @param id 工种关联关系主键
     * @return 结果
     */
    public int deleteEffiTypeRelationById(Long id);

    /**
     * 批量绑定工种到指定关联对象
     * 
     * @param relationType 关联类型（task/work/project）
     * @param relationId 关联ID
     * @param typeIds 工种ID数组
     * @return 结果
     */
    public int batchBindTypes(String relationType, Long relationId, Long[] typeIds);

    /**
     * 根据关联类型和关联ID删除所有关联
     * 
     * @param relationType 关联类型
     * @param relationId 关联ID
     * @return 结果
     */
    public int deleteByRelation(String relationType, Long relationId);

    /**
     * 查询某个工种的所有关联关系
     * 
     * @param typeId 工种ID
     * @return 关联关系列表
     */
    public List<EffiTypeRelation> selectByTypeId(Long typeId);
}
