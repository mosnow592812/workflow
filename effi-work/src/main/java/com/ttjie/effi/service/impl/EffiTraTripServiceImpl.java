package com.ttjie.effi.service.impl;

import java.util.List;
import java.util.stream.Collectors;

import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.dto.QueryTripDTO;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.mapper.EffiWorkMapper;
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
    @Autowired
    protected EffiWorkMapper effiWorkMapper;
    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;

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

    /**
     * 查询当前工作行程数据
     * @param id
     * @return
     */
    @Override
    public List<EffiTraTrip> queryTripData(Long id) {
        EffiWork work = effiWorkMapper.selectEffiWorkById(id);// 查询工作
        List<EffiTqDevices> devicesList = effiTqDevicesMapper.selectListByIds(work.getDeviceId());
        String startTime = DateUtils.dateTime(work.getStartTime()) + " 00:00:00";
        String endTime = DateUtils.dateTime(work.getEndTime()) + " 23:59:59";
        QueryTripDTO  tripDTO = new QueryTripDTO();
        tripDTO.setStartTime(startTime);
        tripDTO.setEndTime(endTime);
        tripDTO.setImeis(devicesList.stream().map(EffiTqDevices::getImei).collect(Collectors.toList()));
        return effiTraTripMapper.queryTripData(tripDTO);
    }


}
