package com.ruoyi.workflow.service;

import java.util.List;
import com.ruoyi.workflow.domain.WkAlarm;

/**
 * 告警信息Service接口
 * 
 * @author ruoyi
 */
public interface IWkAlarmService 
{
    /**
     * 查询告警信息
     * 
     * @param id 告警信息主键
     * @return 告警信息
     */
    public WkAlarm selectWkAlarmById(Long id);

    /**
     * 查询告警信息列表
     * 
     * @param wkAlarm 告警信息
     * @return 告警信息集合
     */
    public List<WkAlarm> selectWkAlarmList(WkAlarm wkAlarm);

    /**
     * 新增告警信息
     * 
     * @param wkAlarm 告警信息
     * @return 结果
     */
    public int insertWkAlarm(WkAlarm wkAlarm);

    /**
     * 修改告警信息
     * 
     * @param wkAlarm 告警信息
     * @return 结果
     */
    public int updateWkAlarm(WkAlarm wkAlarm);

    /**
     * 批量删除告警信息
     * 
     * @param ids 需要删除的告警信息主键集合
     * @return 结果
     */
    public int deleteWkAlarmByIds(Long[] ids);

    /**
     * 删除告警信息信息
     * 
     * @param id 告警信息主键
     * @return 结果
     */
    public int deleteWkAlarmById(Long id);



}
