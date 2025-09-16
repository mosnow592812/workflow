package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.service.IEffiTqDevicesService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * 用户列（图强）Service业务层处理
 *
 * @author ttjie
 */
public class EffiTqDevicesServiceImpl implements IEffiTqDevicesService
{
    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;

    /**
     * 查询用户列（图强）
     *
     * @param id 用户列（图强）主键
     * @return 用户列（图强）
     */
    @Override
    public EffiTqDevices selectEffiTqDevicesById(Long id)
    {
        return effiTqDevicesMapper.selectEffiTqDevicesById(id);
    }

    /**
     * 查询用户列（图强）列表
     *
     * @param effiTqDevices 用户列（图强）
     * @return 用户列（图强）
     */
    @Override
    public List<EffiTqDevices> selectEffiTqDevicesList(EffiTqDevices effiTqDevices)
    {
        return effiTqDevicesMapper.selectEffiTqDevicesList(effiTqDevices);
    }

    /**
     * 新增用户列（图强）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 结果
     */
    @Override
    public int insertEffiTqDevices(EffiTqDevices effiTqDevices)
    {
        effiTqDevices.setCreateTime(DateUtils.getNowDate());
        return effiTqDevicesMapper.insertEffiTqDevices(effiTqDevices);
    }

    /**
     * 修改用户列（图强）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 结果
     */
    @Override
    public int updateEffiTqDevices(EffiTqDevices effiTqDevices)
    {
        effiTqDevices.setUpdateTime(DateUtils.getNowDate());
        return effiTqDevicesMapper.updateEffiTqDevices(effiTqDevices);
    }

    /**
     * 批量删除用户列（图强）
     *
     * @param ids 需要删除的用户列（图强）主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqDevicesByIds(Long[] ids)
    {
        return effiTqDevicesMapper.deleteEffiTqDevicesByIds(ids);
    }

    /**
     * 删除用户列（图强）信息
     *
     * @param id 用户列（图强）主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqDevicesById(Long id)
    {
        return effiTqDevicesMapper.deleteEffiTqDevicesById(id);
    }

    /**
     * 查询当前可绑定设备列表（若当前用户已经绑定设备，同时查询该设备）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 用户列（图强）集合
     */
    @Override
    public List<EffiTqDevices> selectUnallocatedDevicesList(EffiTqDevices effiTqDevices)
    {
        return effiTqDevicesMapper.selectUnallocatedDevicesList(effiTqDevices);
    }



}
