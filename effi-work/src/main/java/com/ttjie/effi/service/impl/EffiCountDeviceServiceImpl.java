package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiCountDeviceMapper;
import com.ttjie.effi.domain.EffiCountDevice;
import com.ttjie.effi.service.IEffiCountDeviceService;

/**
 * 员工角度Service业务层处理
 * 
 * @author ttjie
 */
public class EffiCountDeviceServiceImpl implements IEffiCountDeviceService
{
    @Autowired
    protected EffiCountDeviceMapper effiCountDeviceMapper;

    /**
     * 查询员工角度
     * 
     * @param id 员工角度主键
     * @return 员工角度
     */
    @Override
    public EffiCountDevice selectEffiCountDeviceById(Long id)
    {
        return effiCountDeviceMapper.selectEffiCountDeviceById(id);
    }

    /**
     * 查询员工角度列表
     * 
     * @param effiCountDevice 员工角度
     * @return 员工角度
     */
    @Override
    public List<EffiCountDevice> selectEffiCountDeviceList(EffiCountDevice effiCountDevice)
    {
        return effiCountDeviceMapper.selectEffiCountDeviceList(effiCountDevice);
    }

    /**
     * 新增员工角度
     * 
     * @param effiCountDevice 员工角度
     * @return 结果
     */
    @Override
    public int insertEffiCountDevice(EffiCountDevice effiCountDevice)
    {
        effiCountDevice.setCreateTime(DateUtils.getNowDate());
        return effiCountDeviceMapper.insertEffiCountDevice(effiCountDevice);
    }

    /**
     * 修改员工角度
     * 
     * @param effiCountDevice 员工角度
     * @return 结果
     */
    @Override
    public int updateEffiCountDevice(EffiCountDevice effiCountDevice)
    {
        effiCountDevice.setUpdateTime(DateUtils.getNowDate());
        return effiCountDeviceMapper.updateEffiCountDevice(effiCountDevice);
    }

    /**
     * 批量删除员工角度
     * 
     * @param ids 需要删除的员工角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountDeviceByIds(Long[] ids)
    {
        return effiCountDeviceMapper.deleteEffiCountDeviceByIds(ids);
    }

    /**
     * 删除员工角度信息
     * 
     * @param id 员工角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountDeviceById(Long id)
    {
        return effiCountDeviceMapper.deleteEffiCountDeviceById(id);
    }



}
