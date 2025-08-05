package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTypeMapper;
import com.ttjie.effi.domain.EffiType;
import com.ttjie.effi.service.IEffiTypeService;

/**
 * 工种类型Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTypeServiceImpl implements IEffiTypeService
{
    @Autowired
    protected EffiTypeMapper effiTypeMapper;

    /**
     * 查询工种类型
     * 
     * @param id 工种类型主键
     * @return 工种类型
     */
    @Override
    public EffiType selectEffiTypeById(Long id)
    {
        return effiTypeMapper.selectEffiTypeById(id);
    }

    /**
     * 查询工种类型列表
     * 
     * @param effiType 工种类型
     * @return 工种类型
     */
    @Override
    public List<EffiType> selectEffiTypeList(EffiType effiType)
    {
        return effiTypeMapper.selectEffiTypeList(effiType);
    }

    /**
     * 新增工种类型
     * 
     * @param effiType 工种类型
     * @return 结果
     */
    @Override
    public int insertEffiType(EffiType effiType)
    {
        effiType.setCreateTime(DateUtils.getNowDate());
        return effiTypeMapper.insertEffiType(effiType);
    }

    /**
     * 修改工种类型
     * 
     * @param effiType 工种类型
     * @return 结果
     */
    @Override
    public int updateEffiType(EffiType effiType)
    {
        effiType.setUpdateTime(DateUtils.getNowDate());
        return effiTypeMapper.updateEffiType(effiType);
    }

    /**
     * 批量删除工种类型
     * 
     * @param ids 需要删除的工种类型主键
     * @return 结果
     */
    @Override
    public int deleteEffiTypeByIds(Long[] ids)
    {
        return effiTypeMapper.deleteEffiTypeByIds(ids);
    }

    /**
     * 删除工种类型信息
     * 
     * @param id 工种类型主键
     * @return 结果
     */
    @Override
    public int deleteEffiTypeById(Long id)
    {
        return effiTypeMapper.deleteEffiTypeById(id);
    }



}
