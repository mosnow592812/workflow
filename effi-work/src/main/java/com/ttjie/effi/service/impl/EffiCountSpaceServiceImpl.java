package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiCountSpaceMapper;
import com.ttjie.effi.domain.EffiCountSpace;
import com.ttjie.effi.service.IEffiCountSpaceService;

/**
 * 场地角度Service业务层处理
 * 
 * @author ttjie
 */
public class EffiCountSpaceServiceImpl implements IEffiCountSpaceService
{
    @Autowired
    protected EffiCountSpaceMapper effiCountSpaceMapper;

    /**
     * 查询场地角度
     * 
     * @param id 场地角度主键
     * @return 场地角度
     */
    @Override
    public EffiCountSpace selectEffiCountSpaceById(Long id)
    {
        return effiCountSpaceMapper.selectEffiCountSpaceById(id);
    }

    /**
     * 查询场地角度列表
     * 
     * @param effiCountSpace 场地角度
     * @return 场地角度
     */
    @Override
    public List<EffiCountSpace> selectEffiCountSpaceList(EffiCountSpace effiCountSpace)
    {
        return effiCountSpaceMapper.selectEffiCountSpaceList(effiCountSpace);
    }

    /**
     * 新增场地角度
     * 
     * @param effiCountSpace 场地角度
     * @return 结果
     */
    @Override
    public int insertEffiCountSpace(EffiCountSpace effiCountSpace)
    {
        effiCountSpace.setCreateTime(DateUtils.getNowDate());
        return effiCountSpaceMapper.insertEffiCountSpace(effiCountSpace);
    }

    /**
     * 修改场地角度
     * 
     * @param effiCountSpace 场地角度
     * @return 结果
     */
    @Override
    public int updateEffiCountSpace(EffiCountSpace effiCountSpace)
    {
        effiCountSpace.setUpdateTime(DateUtils.getNowDate());
        return effiCountSpaceMapper.updateEffiCountSpace(effiCountSpace);
    }

    /**
     * 批量删除场地角度
     * 
     * @param ids 需要删除的场地角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountSpaceByIds(Long[] ids)
    {
        return effiCountSpaceMapper.deleteEffiCountSpaceByIds(ids);
    }

    /**
     * 删除场地角度信息
     * 
     * @param id 场地角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountSpaceById(Long id)
    {
        return effiCountSpaceMapper.deleteEffiCountSpaceById(id);
    }



}
