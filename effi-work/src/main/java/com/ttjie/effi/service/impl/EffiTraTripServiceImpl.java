package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTraTripMapper;
import com.ttjie.effi.domain.EffiTraTrip;
import com.ttjie.effi.service.IEffiTraTripService;

/**
 * 工牌行程数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTraTripServiceImpl implements IEffiTraTripService
{
    @Autowired
    protected EffiTraTripMapper effiTraTripMapper;

    /**
     * 查询工牌行程数据
     * 
     * @param id 工牌行程数据主键
     * @return 工牌行程数据
     */
    @Override
    public EffiTraTrip selectEffiTraTripById(Long id)
    {
        return effiTraTripMapper.selectEffiTraTripById(id);
    }

    /**
     * 查询工牌行程数据列表
     * 
     * @param effiTraTrip 工牌行程数据
     * @return 工牌行程数据
     */
    @Override
    public List<EffiTraTrip> selectEffiTraTripList(EffiTraTrip effiTraTrip)
    {
        return effiTraTripMapper.selectEffiTraTripList(effiTraTrip);
    }

    /**
     * 新增工牌行程数据
     * 
     * @param effiTraTrip 工牌行程数据
     * @return 结果
     */
    @Override
    public int insertEffiTraTrip(EffiTraTrip effiTraTrip)
    {
        effiTraTrip.setCreateTime(DateUtils.getNowDate());
        return effiTraTripMapper.insertEffiTraTrip(effiTraTrip);
    }

    /**
     * 修改工牌行程数据
     * 
     * @param effiTraTrip 工牌行程数据
     * @return 结果
     */
    @Override
    public int updateEffiTraTrip(EffiTraTrip effiTraTrip)
    {
        effiTraTrip.setUpdateTime(DateUtils.getNowDate());
        return effiTraTripMapper.updateEffiTraTrip(effiTraTrip);
    }

    /**
     * 批量删除工牌行程数据
     * 
     * @param ids 需要删除的工牌行程数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraTripByIds(Long[] ids)
    {
        return effiTraTripMapper.deleteEffiTraTripByIds(ids);
    }

    /**
     * 删除工牌行程数据信息
     * 
     * @param id 工牌行程数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraTripById(Long id)
    {
        return effiTraTripMapper.deleteEffiTraTripById(id);
    }



}
