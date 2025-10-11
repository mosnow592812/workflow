package com.ttjie.effi.service.impl;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.dto.QueryAlarmDTO;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.mapper.EffiWorkMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTqAlarmMapper;
import com.ttjie.effi.domain.EffiTqAlarm;
import com.ttjie.effi.service.IEffiTqAlarmService;

/**
 * 告警信息Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTqAlarmServiceImpl implements IEffiTqAlarmService {

    private final static String alram_type_infece = "IN_FENCE";
    private final static String alram_type_outfece = "OUT_FENCE";

    @Autowired
    protected EffiTqAlarmMapper effiTqAlarmMapper;

    @Autowired
    protected EffiWorkMapper effiWorkMapper;

    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;

    /**
     * 查询告警信息
     * 
     * @param id 告警信息主键
     * @return 告警信息
     */
    @Override
    public EffiTqAlarm selectEffiTqAlarmById(Long id)
    {
        return effiTqAlarmMapper.selectEffiTqAlarmById(id);
    }

    /**
     * 查询告警信息列表
     * 
     * @param effiTqAlarm 告警信息
     * @return 告警信息
     */
    @Override
    public List<EffiTqAlarm> selectEffiTqAlarmList(EffiTqAlarm effiTqAlarm)
    {
        return effiTqAlarmMapper.selectEffiTqAlarmList(effiTqAlarm);
    }

    /**
     * 新增告警信息
     * 
     * @param effiTqAlarm 告警信息
     * @return 结果
     */
    @Override
    public int insertEffiTqAlarm(EffiTqAlarm effiTqAlarm)
    {
        effiTqAlarm.setCreateTime(DateUtils.getNowDate());
        return effiTqAlarmMapper.insertEffiTqAlarm(effiTqAlarm);
    }

    /**
     * 修改告警信息
     * 
     * @param effiTqAlarm 告警信息
     * @return 结果
     */
    @Override
    public int updateEffiTqAlarm(EffiTqAlarm effiTqAlarm)
    {
        effiTqAlarm.setUpdateTime(DateUtils.getNowDate());
        return effiTqAlarmMapper.updateEffiTqAlarm(effiTqAlarm);
    }

    /**
     * 批量删除告警信息
     * 
     * @param ids 需要删除的告警信息主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqAlarmByIds(Long[] ids)
    {
        return effiTqAlarmMapper.deleteEffiTqAlarmByIds(ids);
    }

    /**
     * 删除告警信息信息
     * 
     * @param id 告警信息主键
     * @return 结果
     */
    @Override
    public int deleteEffiTqAlarmById(Long id)
    {
        return effiTqAlarmMapper.deleteEffiTqAlarmById(id);
    }

    @Override
    public List<EffiTqAlarm> queryInOutFenceData(Long id) {
        EffiWork work = effiWorkMapper.selectEffiWorkById(id);// 查询工作
        List<EffiTqDevices> devicesList = effiTqDevicesMapper.selectListByIds(work.getDeviceId());
        String startTime = DateUtils.dateTime(work.getStartTime());
        String endTime = DateUtils.dateTime(work.getEndTime());
        String fenceName = work.getFenceName();
        QueryAlarmDTO queryDto = new QueryAlarmDTO();
        queryDto.setStartTime(startTime);
        queryDto.setEndTime(endTime);
        queryDto.setAlarmMsg(fenceName);// 围栏
        List<String> imeis = devicesList.stream().map(EffiTqDevices::getImei).collect(Collectors.toList());
        List<String> alarmTypes = new ArrayList<>();
        alarmTypes.add(alram_type_infece);
        alarmTypes.add(alram_type_outfece);
        queryDto.setAlarmTypes(alarmTypes);
        queryDto.setImeis(imeis);
        return effiTqAlarmMapper.queryEarlyInFence(queryDto);
    }


}
