package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkAlarmMapper;
import com.ruoyi.workflow.domain.WkAlarm;
import com.ruoyi.workflow.service.IWkAlarmService;

/**
 * 告警信息Service业务层处理
 * 
 * @author ruoyi
 */
public class WkAlarmServiceImpl implements IWkAlarmService
{
    @Autowired
    protected WkAlarmMapper wkAlarmMapper;

    /**
     * 查询告警信息
     * 
     * @param id 告警信息主键
     * @return 告警信息
     */
    @Override
    public WkAlarm selectWkAlarmById(Long id)
    {
        return wkAlarmMapper.selectWkAlarmById(id);
    }

    /**
     * 查询告警信息列表
     * 
     * @param wkAlarm 告警信息
     * @return 告警信息
     */
    @Override
    public List<WkAlarm> selectWkAlarmList(WkAlarm wkAlarm)
    {
        return wkAlarmMapper.selectWkAlarmList(wkAlarm);
    }

    /**
     * 新增告警信息
     * 
     * @param wkAlarm 告警信息
     * @return 结果
     */
    @Override
    public int insertWkAlarm(WkAlarm wkAlarm)
    {
        wkAlarm.setCreateTime(DateUtils.getNowDate());
        return wkAlarmMapper.insertWkAlarm(wkAlarm);
    }

    /**
     * 修改告警信息
     * 
     * @param wkAlarm 告警信息
     * @return 结果
     */
    @Override
    public int updateWkAlarm(WkAlarm wkAlarm)
    {
        wkAlarm.setUpdateTime(DateUtils.getNowDate());
        return wkAlarmMapper.updateWkAlarm(wkAlarm);
    }

    /**
     * 批量删除告警信息
     * 
     * @param ids 需要删除的告警信息主键
     * @return 结果
     */
    @Override
    public int deleteWkAlarmByIds(Long[] ids)
    {
        return wkAlarmMapper.deleteWkAlarmByIds(ids);
    }

    /**
     * 删除告警信息信息
     * 
     * @param id 告警信息主键
     * @return 结果
     */
    @Override
    public int deleteWkAlarmById(Long id)
    {
        return wkAlarmMapper.deleteWkAlarmById(id);
    }



}
