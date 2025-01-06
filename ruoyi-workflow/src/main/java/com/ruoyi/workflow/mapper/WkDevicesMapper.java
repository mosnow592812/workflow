package com.ruoyi.workflow.mapper;

import java.util.List;
import com.ruoyi.workflow.domain.WkDevices;

/**
 * 设备列（图强）Mapper接口
 * 
 * @author ruoyi
 */
public interface WkDevicesMapper 
{
    /**
     * 查询设备列（图强）
     * 
     * @param id 设备列（图强）主键
     * @return 设备列（图强）
     */
    public WkDevices selectWkDevicesById(Long id);

    /**
     * 查询设备列（图强）列表
     * 
     * @param wkDevices 设备列（图强）
     * @return 设备列（图强）集合
     */
    public List<WkDevices> selectWkDevicesList(WkDevices wkDevices);

    /**
     * 新增设备列（图强）
     * 
     * @param wkDevices 设备列（图强）
     * @return 结果
     */
    public int insertWkDevices(WkDevices wkDevices);

    /**
     * 修改设备列（图强）
     * 
     * @param wkDevices 设备列（图强）
     * @return 结果
     */
    public int updateWkDevices(WkDevices wkDevices);

    /**
     * 删除设备列（图强）
     * 
     * @param id 设备列（图强）主键
     * @return 结果
     */
    public int deleteWkDevicesById(Long id);

    /**
     * 批量删除设备列（图强）
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteWkDevicesByIds(Long[] ids);
}
