package com.ttjie.effi.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTraStopMapper;
import com.ttjie.effi.domain.EffiTraStop;
import com.ttjie.effi.service.IEffiTraStopService;

/**
 * 工牌轨迹停留数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTraStopServiceImpl implements IEffiTraStopService
{
    @Autowired
    protected EffiTraStopMapper effiTraStopMapper;

    /**
     * 查询工牌轨迹停留数据
     * 
     * @param id 工牌轨迹停留数据主键
     * @return 工牌轨迹停留数据
     */
    @Override
    public EffiTraStop selectEffiTraStopById(Long id)
    {
        return effiTraStopMapper.selectEffiTraStopById(id);
    }

    /**
     * 查询工牌轨迹停留数据列表
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 工牌轨迹停留数据
     */
    @Override
    public List<EffiTraStop> selectEffiTraStopList(EffiTraStop effiTraStop)
    {
        return effiTraStopMapper.selectEffiTraStopList(effiTraStop);
    }

    /**
     * 新增工牌轨迹停留数据
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 结果
     */
    @Override
    public int insertEffiTraStop(EffiTraStop effiTraStop)
    {
        return effiTraStopMapper.insertEffiTraStop(effiTraStop);
    }

    /**
     * 修改工牌轨迹停留数据
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 结果
     */
    @Override
    public int updateEffiTraStop(EffiTraStop effiTraStop)
    {
        return effiTraStopMapper.updateEffiTraStop(effiTraStop);
    }

    /**
     * 批量删除工牌轨迹停留数据
     * 
     * @param ids 需要删除的工牌轨迹停留数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraStopByIds(Long[] ids)
    {
        return effiTraStopMapper.deleteEffiTraStopByIds(ids);
    }

    /**
     * 删除工牌轨迹停留数据信息
     * 
     * @param id 工牌轨迹停留数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraStopById(Long id)
    {
        return effiTraStopMapper.deleteEffiTraStopById(id);
    }



}
