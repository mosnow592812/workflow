package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiCountTypeMapper;
import com.ttjie.effi.domain.EffiCountType;
import com.ttjie.effi.service.IEffiCountTypeService;

/**
 * 工种角度Service业务层处理
 * 
 * @author ttjie
 */
public class EffiCountTypeServiceImpl implements IEffiCountTypeService
{
    @Autowired
    protected EffiCountTypeMapper effiCountTypeMapper;

    /**
     * 查询工种角度
     * 
     * @param id 工种角度主键
     * @return 工种角度
     */
    @Override
    public EffiCountType selectEffiCountTypeById(Long id)
    {
        return effiCountTypeMapper.selectEffiCountTypeById(id);
    }

    /**
     * 查询工种角度列表
     * 
     * @param effiCountType 工种角度
     * @return 工种角度
     */
    @Override
    public List<EffiCountType> selectEffiCountTypeList(EffiCountType effiCountType)
    {
        return effiCountTypeMapper.selectEffiCountTypeList(effiCountType);
    }

    /**
     * 新增工种角度
     * 
     * @param effiCountType 工种角度
     * @return 结果
     */
    @Override
    public int insertEffiCountType(EffiCountType effiCountType)
    {
        effiCountType.setCreateTime(DateUtils.getNowDate());
        return effiCountTypeMapper.insertEffiCountType(effiCountType);
    }

    /**
     * 修改工种角度
     * 
     * @param effiCountType 工种角度
     * @return 结果
     */
    @Override
    public int updateEffiCountType(EffiCountType effiCountType)
    {
        effiCountType.setUpdateTime(DateUtils.getNowDate());
        return effiCountTypeMapper.updateEffiCountType(effiCountType);
    }

    /**
     * 批量删除工种角度
     * 
     * @param ids 需要删除的工种角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountTypeByIds(Long[] ids)
    {
        return effiCountTypeMapper.deleteEffiCountTypeByIds(ids);
    }

    /**
     * 删除工种角度信息
     * 
     * @param id 工种角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountTypeById(Long id)
    {
        return effiCountTypeMapper.deleteEffiCountTypeById(id);
    }



}
