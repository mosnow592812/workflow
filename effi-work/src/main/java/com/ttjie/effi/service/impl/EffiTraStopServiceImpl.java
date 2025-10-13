package com.ttjie.effi.service.impl;

import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.domain.EffiTraStop;
import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.dto.QueryTripDTO;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.mapper.EffiTraStopMapper;
import com.ttjie.effi.mapper.EffiWorkMapper;
import com.ttjie.effi.service.IEffiTraStopService;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 工牌轨迹停留数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTraStopServiceImpl implements IEffiTraStopService
{
    @Autowired
    protected EffiTraStopMapper effiTraStopMapper;
    @Autowired
    protected EffiWorkMapper effiWorkMapper;
    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;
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

    /**
     * 查询当日工作停留数据
     * @param id
     * @return
     */
    @Override
    public List<EffiTraStop> queryStopData(Long id) {
        EffiWork work = effiWorkMapper.selectEffiWorkById(id);// 查询工作
        List<EffiTqDevices> devicesList = effiTqDevicesMapper.selectListByIds(work.getDeviceId());
        String startTime = DateUtils.dateTime(work.getStartTime()) + " 00:00:00";
        String endTime = DateUtils.dateTime(work.getEndTime()) + " 23:59:59";
        QueryTripDTO tripDTO = new QueryTripDTO();
        tripDTO.setStartTime(startTime);
        tripDTO.setEndTime(endTime);
        tripDTO.setImeis(devicesList.stream().map(EffiTqDevices::getImei).collect(Collectors.toList()));
        return effiTraStopMapper.queryStopData(tripDTO);
    }


}
