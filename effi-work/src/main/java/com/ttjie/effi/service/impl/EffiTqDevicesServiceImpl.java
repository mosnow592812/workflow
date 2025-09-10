package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.service.IEffiTqDevicesService;

/**
 * 用户列表Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTqDevicesServiceImpl implements IEffiTqDevicesService
{
    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;

    /**
     * 查询用户列表
     * 
     * @param id 用户列表主键
     * @return 用户列表
     */
    @Override
    public EffiTqDevices selectEffiTqDevicesById(Long id)
    {
        return effiTqDevicesMapper.selectEffiTqDevicesById(id);
    }

    /**
     * 查询用户列表列表
     * 
     * @param effiTqDevices 用户列表
     * @return 用户列表
     */
    @Override
    public List<EffiTqDevices> selectEffiTqDevicesList(EffiTqDevices effiTqDevices)
    {
        return effiTqDevicesMapper.selectEffiTqDevicesList(effiTqDevices);
    }

    /**
     * 新增用户列表
     * 
     * @param effiTqDevices 用户列表
     * @return 结果
     */
    @Override
    public int insertEffiTqDevices(EffiTqDevices effiTqDevices)
    {
        effiTqDevices.setCreateTime(DateUtils.getNowDate());
        return effiTqDevicesMapper.insertEffiTqDevices(effiTqDevices);
    }

    /**
     * 修改用户列表
     * 
     * @param effiTqDevices 用户列表
     * @return 结果
     */
    @Override
    public int updateEffiTqDevices(EffiTqDevices effiTqDevices)
    {
        effiTqDevices.setUpdateTime(DateUtils.getNowDate());
        return effiTqDevicesMapper.updateEffiTqDevices(effiTqDevices);
    }

    /**
     * 批量删除用户列表
     * 
     * @param ids 需要删除的用户列表主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqDevicesByIds(Long[] ids)
    {
        return effiTqDevicesMapper.deleteEffiTqDevicesByIds(ids);
    }

    /**
     * 删除用户列表信息
     * 
     * @param id 用户列表主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqDevicesById(Long id)
    {
        return effiTqDevicesMapper.deleteEffiTqDevicesById(id);
    }



}
