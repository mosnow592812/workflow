package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTypeRelation;
import org.apache.ibatis.annotations.Param;

/**
 * 工种关联关系Mapper接口
 * 
 * @author ttjie
 * @date 2026-02-13
 */
public interface EffiTypeRelationMapper 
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
     * 删除工种关联关系
     * 
     * @param id 工种关联关系主键
     * @return 结果
     */
    public int deleteEffiTypeRelationById(Long id);

    /**
     * 批量删除工种关联关系
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTypeRelationByIds(Long[] ids);

    /**
     * 根据关联类型和关联ID删除关联关系
     * 
     * @param relationType 关联类型
     * @param relationId 关联ID
     * @return 结果
     */
    public int deleteByRelation(@Param("relationType") String relationType, @Param("relationId") Long relationId);

    /**
     * 批量插入工种关联关系
     * 
     * @param list 工种关联关系列表
     * @return 结果
     */
    public int batchInsertEffiTypeRelation(List<EffiTypeRelation> list);

    /**
     * 查询某个工种的所有关联关系
     * 
     * @param typeId 工种ID
     * @return 关联关系列表
     */
    public List<EffiTypeRelation> selectByTypeId(Long typeId);

    /**
     * 检查工种关联是否已存在
     * 
     * @param typeId 工种ID
     * @param relationType 关联类型
     * @param relationId 关联ID
     * @return 结果
     */
    public EffiTypeRelation checkRelationExists(@Param("typeId") Long typeId, 
                                                 @Param("relationType") String relationType, 
                                                 @Param("relationId") Long relationId);
}
