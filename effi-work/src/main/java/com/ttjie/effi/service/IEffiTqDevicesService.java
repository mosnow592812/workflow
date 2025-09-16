package com.ttjie.effi.service;

import java.util.List;

import com.ttjie.effi.domain.EffiTqDevices;

/**
 * 用户列（图强）Service接口
 *
 * @author ttjie
 */
public interface IEffiTqDevicesService
{
    /**
     * 查询用户列（图强）
     *
     * @param id 用户列（图强）主键
     * @return 用户列（图强）
     */
    public EffiTqDevices selectEffiTqDevicesById(Long id);

    /**
     * 查询用户列（图强）列表
     *
     * @param effiTqDevices 用户列（图强）
     * @return 用户列（图强）集合
     */
    public List<EffiTqDevices> selectEffiTqDevicesList(EffiTqDevices effiTqDevices);

    /**
     * 新增用户列（图强）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 结果
     */
    public int insertEffiTqDevices(EffiTqDevices effiTqDevices);

    /**
     * 修改用户列（图强）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 结果
     */
    public int updateEffiTqDevices(EffiTqDevices effiTqDevices);

    /**
     * 批量删除用户列（图强）
     *
     * @param ids 需要删除的用户列（图强）主键集合
     * @return 结果
     */
    public int deleteEffiTqDevicesByIds(Long[] ids);

    /**
     * 删除用户列（图强）信息
     *
     * @param id 用户列（图强）主键
     * @return 结果
     */
    public int deleteEffiTqDevicesById(Long id);


    /**
     * 查询当前可绑定设备列表（若当前用户已经绑定设备，同时查询该设备）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 用户列（图强）集合
     */
    public List<EffiTqDevices> selectUnallocatedDevicesList(EffiTqDevices effiTqDevices);
}
