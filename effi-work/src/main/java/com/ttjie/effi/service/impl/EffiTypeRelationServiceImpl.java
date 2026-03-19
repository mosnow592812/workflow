package com.ttjie.effi.service.impl;

import java.util.ArrayList;
import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ttjie.effi.mapper.EffiTypeRelationMapper;
import com.ttjie.effi.domain.EffiTypeRelation;
import com.ttjie.effi.service.IEffiTypeRelationService;
import com.ttjie.common.utils.SecurityUtils;

/**
 * 工种关联关系Service业务层处理
 * 
 * @author ttjie
 * @date 2026-02-13
 */
@Service
public class EffiTypeRelationServiceImpl implements IEffiTypeRelationService 
{
    @Autowired
    private EffiTypeRelationMapper effiTypeRelationMapper;

    /**
     * 查询工种关联关系
     * 
     * @param id 工种关联关系主键
     * @return 工种关联关系
     */
    @Override
    public EffiTypeRelation selectEffiTypeRelationById(Long id)
    {
        return effiTypeRelationMapper.selectEffiTypeRelationById(id);
    }

    /**
     * 查询工种关联关系列表
     * 
     * @param effiTypeRelation 工种关联关系
     * @return 工种关联关系
     */
    @Override
    public List<EffiTypeRelation> selectEffiTypeRelationList(EffiTypeRelation effiTypeRelation)
    {
        return effiTypeRelationMapper.selectEffiTypeRelationList(effiTypeRelation);
    }

    /**
     * 新增工种关联关系
     * 
     * @param effiTypeRelation 工种关联关系
     * @return 结果
     */
    @Override
    public int insertEffiTypeRelation(EffiTypeRelation effiTypeRelation)
    {
        // 检查是否已存在
        EffiTypeRelation exists = effiTypeRelationMapper.checkRelationExists(
            effiTypeRelation.getTypeId(),
            effiTypeRelation.getRelationType(),
            effiTypeRelation.getRelationId()
        );
        
        if (exists != null) {
            // 已存在则不重复插入
            return 0;
        }
        
        effiTypeRelation.setCreateTime(DateUtils.getNowDate());
        effiTypeRelation.setCreateBy(SecurityUtils.getUsername());
        return effiTypeRelationMapper.insertEffiTypeRelation(effiTypeRelation);
    }

    /**
     * 修改工种关联关系
     * 
     * @param effiTypeRelation 工种关联关系
     * @return 结果
     */
    @Override
    public int updateEffiTypeRelation(EffiTypeRelation effiTypeRelation)
    {
        effiTypeRelation.setUpdateTime(DateUtils.getNowDate());
        effiTypeRelation.setUpdateBy(SecurityUtils.getUsername());
        return effiTypeRelationMapper.updateEffiTypeRelation(effiTypeRelation);
    }

    /**
     * 批量删除工种关联关系
     * 
     * @param ids 需要删除的工种关联关系主键
     * @return 结果
     */
    @Override
    public int deleteEffiTypeRelationByIds(Long[] ids)
    {
        return effiTypeRelationMapper.deleteEffiTypeRelationByIds(ids);
    }

    /**
     * 删除工种关联关系信息
     * 
     * @param id 工种关联关系主键
     * @return 结果
     */
    @Override
    public int deleteEffiTypeRelationById(Long id)
    {
        return effiTypeRelationMapper.deleteEffiTypeRelationById(id);
    }

    /**
     * 批量绑定工种到指定关联对象
     * 
     * @param relationType 关联类型（task/work/project）
     * @param relationId 关联ID
     * @param typeIds 工种ID数组
     * @return 结果
     */
    @Override
    @Transactional
    public int batchBindTypes(String relationType, Long relationId, Long[] typeIds)
    {
        // 先删除原有关联
        effiTypeRelationMapper.deleteByRelation(relationType, relationId);
        
        // 批量插入新关联
        if (typeIds != null && typeIds.length > 0) {
            List<EffiTypeRelation> list = new ArrayList<>();
            String createBy = SecurityUtils.getUsername();
            
            for (int i = 0; i < typeIds.length; i++) {
                EffiTypeRelation relation = new EffiTypeRelation();
                relation.setTypeId(typeIds[i]);
                relation.setRelationType(relationType);
                relation.setRelationId(relationId);
                relation.setSortOrder(i + 1);
                relation.setStatus("0");
                relation.setCreateBy(createBy);
                list.add(relation);
            }
            
            return effiTypeRelationMapper.batchInsertEffiTypeRelation(list);
        }
        
        return 0;
    }

    /**
     * 根据关联类型和关联ID删除所有关联
     * 
     * @param relationType 关联类型
     * @param relationId 关联ID
     * @return 结果
     */
    @Override
    public int deleteByRelation(String relationType, Long relationId)
    {
        return effiTypeRelationMapper.deleteByRelation(relationType, relationId);
    }

    /**
     * 查询某个工种的所有关联关系
     * 
     * @param typeId 工种ID
     * @return 关联关系列表
     */
    @Override
    public List<EffiTypeRelation> selectByTypeId(Long typeId)
    {
        return effiTypeRelationMapper.selectByTypeId(typeId);
    }
}
