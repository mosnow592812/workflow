package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkDevicesMapper;
import com.ruoyi.workflow.domain.WkDevices;
import com.ruoyi.workflow.service.IWkDevicesService;

/**
 * 设备列（图强）Service业务层处理
 * 
 * @author ruoyi
 */
public class WkDevicesServiceImpl implements IWkDevicesService
{
    @Autowired
    protected WkDevicesMapper wkDevicesMapper;

    /**
     * 查询设备列（图强）
     * 
     * @param id 设备列（图强）主键
     * @return 设备列（图强）
     */
    @Override
    public WkDevices selectWkDevicesById(Long id)
    {
        return wkDevicesMapper.selectWkDevicesById(id);
    }

    /**
     * 查询设备列（图强）列表
     * 
     * @param wkDevices 设备列（图强）
     * @return 设备列（图强）
     */
    @Override
    public List<WkDevices> selectWkDevicesList(WkDevices wkDevices)
    {
        return wkDevicesMapper.selectWkDevicesList(wkDevices);
    }

    /**
     * 新增设备列（图强）
     * 
     * @param wkDevices 设备列（图强）
     * @return 结果
     */
    @Override
    public int insertWkDevices(WkDevices wkDevices)
    {
        wkDevices.setCreateTime(DateUtils.getNowDate());
        return wkDevicesMapper.insertWkDevices(wkDevices);
    }

    /**
     * 修改设备列（图强）
     * 
     * @param wkDevices 设备列（图强）
     * @return 结果
     */
    @Override
    public int updateWkDevices(WkDevices wkDevices)
    {
        wkDevices.setUpdateTime(DateUtils.getNowDate());
        return wkDevicesMapper.updateWkDevices(wkDevices);
    }

    /**
     * 批量删除设备列（图强）
     * 
     * @param ids 需要删除的设备列（图强）主键
     * @return 结果
     */
    @Override
    public int deleteWkDevicesByIds(Long[] ids)
    {
        return wkDevicesMapper.deleteWkDevicesByIds(ids);
    }

    /**
     * 删除设备列（图强）信息
     * 
     * @param id 设备列（图强）主键
     * @return 结果
     */
    @Override
    public int deleteWkDevicesById(Long id)
    {
        return wkDevicesMapper.deleteWkDevicesById(id);
    }



}
