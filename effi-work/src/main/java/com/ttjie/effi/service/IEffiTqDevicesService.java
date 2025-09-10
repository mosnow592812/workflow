package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTqDevices;

/**
 * 用户列表Service接口
 * 
 * @author ttjie
 */
public interface IEffiTqDevicesService 
{
    /**
     * 查询用户列表
     * 
     * @param id 用户列表主键
     * @return 用户列表
     */
    public EffiTqDevices selectEffiTqDevicesById(Long id);

    /**
     * 查询用户列表列表
     * 
     * @param effiTqDevices 用户列表
     * @return 用户列表集合
     */
    public List<EffiTqDevices> selectEffiTqDevicesList(EffiTqDevices effiTqDevices);

    /**
     * 新增用户列表
     * 
     * @param effiTqDevices 用户列表
     * @return 结果
     */
    public int insertEffiTqDevices(EffiTqDevices effiTqDevices);

    /**
     * 修改用户列表
     * 
     * @param effiTqDevices 用户列表
     * @return 结果
     */
    public int updateEffiTqDevices(EffiTqDevices effiTqDevices);

    /**
     * 批量删除用户列表
     * 
     * @param ids 需要删除的用户列表主键集合
     * @return 结果
     */
    public int deleteEffiTqDevicesByIds(Long[] ids);

    /**
     * 删除用户列表信息
     * 
     * @param id 用户列表主键
     * @return 结果
     */
    public int deleteEffiTqDevicesById(Long id);



}
