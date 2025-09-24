package com.ttjie.effi.mapper;

import java.util.List;

import com.ttjie.effi.domain.EffiTqDevices;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户列（图强）Mapper接口
 *
 * @author ttjie
 */
@Mapper
public interface EffiTqDevicesMapper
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
     * ids查询设备列表
     * @param ids
     * @return
     */
    public List<EffiTqDevices> selectListByIds(String ids);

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
     * 删除用户列（图强）
     *
     * @param id 用户列（图强）主键
     * @return 结果
     */
    public int deleteEffiTqDevicesById(Long id);

    /**
     * 批量删除用户列（图强）
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTqDevicesByIds(Long[] ids);


    /**
     * 查询当前可绑定设备列表（若当前用户已经绑定设备，同时查询该设备）
     *
     * @param effiTqDevices 用户列（图强）
     * @return 用户列（图强）集合
     */
    public List<EffiTqDevices> selectUnallocatedDevicesList(EffiTqDevices effiTqDevices);
}
