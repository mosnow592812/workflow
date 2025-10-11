package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTqAlarm;

/**
 * 告警信息Service接口
 * 
 * @author ttjie
 */
public interface IEffiTqAlarmService 
{
    /**
     * 查询告警信息
     * 
     * @param id 告警信息主键
     * @return 告警信息
     */
    public EffiTqAlarm selectEffiTqAlarmById(Long id);

    /**
     * 查询告警信息列表
     * 
     * @param effiTqAlarm 告警信息
     * @return 告警信息集合
     */
    public List<EffiTqAlarm> selectEffiTqAlarmList(EffiTqAlarm effiTqAlarm);

    /**
     * 新增告警信息
     * 
     * @param effiTqAlarm 告警信息
     * @return 结果
     */
    public int insertEffiTqAlarm(EffiTqAlarm effiTqAlarm);

    /**
     * 修改告警信息
     * 
     * @param effiTqAlarm 告警信息
     * @return 结果
     */
    public int updateEffiTqAlarm(EffiTqAlarm effiTqAlarm);

    /**
     * 批量删除告警信息
     * 
     * @param ids 需要删除的告警信息主键集合
     * @return 结果
     */
    public int deleteEffiTqAlarmByIds(Long[] ids);

    /**
     * 删除告警信息信息
     * 
     * @param id 告警信息主键
     * @return 结果
     */
    public int deleteEffiTqAlarmById(Long id);


    public List<EffiTqAlarm> queryInOutFenceData(Long id);
}
