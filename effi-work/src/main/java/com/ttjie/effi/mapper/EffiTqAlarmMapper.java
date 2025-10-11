package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTqAlarm;
import com.ttjie.effi.dto.QueryAlarmDTO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 告警信息Mapper接口
 * 
 * @author ttjie
 */
@Mapper
public interface EffiTqAlarmMapper 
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
     * 删除告警信息
     * 
     * @param id 告警信息主键
     * @return 结果
     */
    public int deleteEffiTqAlarmById(Long id);

    /**
     * 批量删除告警信息
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTqAlarmByIds(Long[] ids);

    /**
     * 查询当前工作当日最早、晚进入围栏数据
     * @return
     */
    public List<EffiTqAlarm> queryEarlyInFence(QueryAlarmDTO queryAlarmDTO);
}
