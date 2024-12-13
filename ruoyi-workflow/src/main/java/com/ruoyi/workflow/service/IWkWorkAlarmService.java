package com.ruoyi.workflow.service;

import java.util.List;
import com.ruoyi.workflow.domain.WkWorkAlarm;

/**
 * 工作告警Service接口
 * 
 * @author ruoyi
 */
public interface IWkWorkAlarmService 
{
    /**
     * 查询工作告警
     * 
     * @param id 工作告警主键
     * @return 工作告警
     */
    public WkWorkAlarm selectWkWorkAlarmById(Long id);

    /**
     * 查询工作告警列表
     * 
     * @param wkWorkAlarm 工作告警
     * @return 工作告警集合
     */
    public List<WkWorkAlarm> selectWkWorkAlarmList(WkWorkAlarm wkWorkAlarm);

    /**
     * 新增工作告警
     * 
     * @param wkWorkAlarm 工作告警
     * @return 结果
     */
    public int insertWkWorkAlarm(WkWorkAlarm wkWorkAlarm);

    /**
     * 修改工作告警
     * 
     * @param wkWorkAlarm 工作告警
     * @return 结果
     */
    public int updateWkWorkAlarm(WkWorkAlarm wkWorkAlarm);

    /**
     * 批量删除工作告警
     * 
     * @param ids 需要删除的工作告警主键集合
     * @return 结果
     */
    public int deleteWkWorkAlarmByIds(Long[] ids);

    /**
     * 删除工作告警信息
     * 
     * @param id 工作告警主键
     * @return 结果
     */
    public int deleteWkWorkAlarmById(Long id);



}
