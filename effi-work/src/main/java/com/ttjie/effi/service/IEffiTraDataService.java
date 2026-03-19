package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTraData;

/**
 * 工牌轨迹数据Service接口
 * 
 * @author ttjie
 */
public interface IEffiTraDataService 
{
    /**
     * 查询工牌轨迹数据
     * 
     * @param id 工牌轨迹数据主键
     * @return 工牌轨迹数据
     */
    public EffiTraData selectEffiTraDataById(Long id);

    /**
     * 查询工牌轨迹数据列表
     * 
     * @param effiTraData 工牌轨迹数据
     * @return 工牌轨迹数据集合
     */
    public List<EffiTraData> selectEffiTraDataList(EffiTraData effiTraData);

    /**
     * 新增工牌轨迹数据
     *
     * @param effiTraData 工牌轨迹数据
     * @return 结果
     */
    public int insertEffiTraData(EffiTraData effiTraData);

    /**
     * 修改工牌轨迹数据
     * 
     * @param effiTraData 工牌轨迹数据
     * @return 结果
     */
    public int updateEffiTraData(EffiTraData effiTraData);

    /**
     * 批量删除工牌轨迹数据
     * 
     * @param ids 需要删除的工牌轨迹数据主键集合
     * @return 结果
     */
    public int deleteEffiTraDataByIds(Long[] ids);

    /**
     * 删除工牌轨迹数据信息
     * 
     * @param id 工牌轨迹数据主键
     * @return 结果
     */
    public int deleteEffiTraDataById(Long id);

    /**
     * 批量插入工牌轨迹数据
     *
     * @param effiTraDataList 批量插入工牌轨迹数据
     * @return 结果
     */
    public int batchInsert(List<EffiTraData> effiTraDataList);

    /**
     * 按设备IMEI + 日期查询轨迹（不分页，按 gps_time 升序）
     *
     * @param imei 设备IMEI
     * @param date 日期 yyyy-MM-dd
     * @return 轨迹点列表
     */
    List<EffiTraData> selectTrackByImeiAndDate(String imei, String date);

}
