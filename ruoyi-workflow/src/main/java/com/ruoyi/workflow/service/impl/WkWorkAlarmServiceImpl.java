package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkWorkAlarmMapper;
import com.ruoyi.workflow.domain.WkWorkAlarm;
import com.ruoyi.workflow.service.IWkWorkAlarmService;

/**
 * 工作告警Service业务层处理
 * 
 * @author ruoyi
 */
@Service
public class WkWorkAlarmServiceImpl implements IWkWorkAlarmService 
{
    @Autowired
    private WkWorkAlarmMapper wkWorkAlarmMapper;

    /**
     * 查询工作告警
     * 
     * @param id 工作告警主键
     * @return 工作告警
     */
    @Override
    public WkWorkAlarm selectWkWorkAlarmById(Long id)
    {
        return wkWorkAlarmMapper.selectWkWorkAlarmById(id);
    }

    /**
     * 查询工作告警列表
     * 
     * @param wkWorkAlarm 工作告警
     * @return 工作告警
     */
    @Override
    public List<WkWorkAlarm> selectWkWorkAlarmList(WkWorkAlarm wkWorkAlarm)
    {
        return wkWorkAlarmMapper.selectWkWorkAlarmList(wkWorkAlarm);
    }

    /**
     * 新增工作告警
     * 
     * @param wkWorkAlarm 工作告警
     * @return 结果
     */
    @Override
    public int insertWkWorkAlarm(WkWorkAlarm wkWorkAlarm)
    {
        wkWorkAlarm.setCreateTime(DateUtils.getNowDate());
        return wkWorkAlarmMapper.insertWkWorkAlarm(wkWorkAlarm);
    }

    /**
     * 修改工作告警
     * 
     * @param wkWorkAlarm 工作告警
     * @return 结果
     */
    @Override
    public int updateWkWorkAlarm(WkWorkAlarm wkWorkAlarm)
    {
        wkWorkAlarm.setUpdateTime(DateUtils.getNowDate());
        return wkWorkAlarmMapper.updateWkWorkAlarm(wkWorkAlarm);
    }

    /**
     * 批量删除工作告警
     * 
     * @param ids 需要删除的工作告警主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkAlarmByIds(Long[] ids)
    {
        return wkWorkAlarmMapper.deleteWkWorkAlarmByIds(ids);
    }

    /**
     * 删除工作告警信息
     * 
     * @param id 工作告警主键
     * @return 结果
     */
    @Override
    public int deleteWkWorkAlarmById(Long id)
    {
        return wkWorkAlarmMapper.deleteWkWorkAlarmById(id);
    }



}
