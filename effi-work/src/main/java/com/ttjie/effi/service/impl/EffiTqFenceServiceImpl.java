package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTqFenceMapper;
import com.ttjie.effi.domain.EffiTqFence;
import com.ttjie.effi.service.IEffiTqFenceService;

/**
 * 围栏数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTqFenceServiceImpl implements IEffiTqFenceService
{
    @Autowired
    protected EffiTqFenceMapper effiTqFenceMapper;

    /**
     * 查询围栏数据
     * 
     * @param id 围栏数据主键
     * @return 围栏数据
     */
    @Override
    public EffiTqFence selectEffiTqFenceById(Long id)
    {
        return effiTqFenceMapper.selectEffiTqFenceById(id);
    }

    /**
     * 查询围栏数据列表
     * 
     * @param effiTqFence 围栏数据
     * @return 围栏数据
     */
    @Override
    public List<EffiTqFence> selectEffiTqFenceList(EffiTqFence effiTqFence)
    {
        return effiTqFenceMapper.selectEffiTqFenceList(effiTqFence);
    }

    /**
     * 新增围栏数据
     * 
     * @param effiTqFence 围栏数据
     * @return 结果
     */
    @Override
    public int insertEffiTqFence(EffiTqFence effiTqFence)
    {
        effiTqFence.setCreateTime(DateUtils.getNowDate());
        return effiTqFenceMapper.insertEffiTqFence(effiTqFence);
    }

    /**
     * 修改围栏数据
     * 
     * @param effiTqFence 围栏数据
     * @return 结果
     */
    @Override
    public int updateEffiTqFence(EffiTqFence effiTqFence)
    {
        return effiTqFenceMapper.updateEffiTqFence(effiTqFence);
    }

    /**
     * 批量删除围栏数据
     * 
     * @param ids 需要删除的围栏数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqFenceByIds(Long[] ids)
    {
        return effiTqFenceMapper.deleteEffiTqFenceByIds(ids);
    }

    /**
     * 删除围栏数据信息
     * 
     * @param id 围栏数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqFenceById(Long id)
    {
        return effiTqFenceMapper.deleteEffiTqFenceById(id);
    }



}
