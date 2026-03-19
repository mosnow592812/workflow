package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTraData;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 工牌轨迹数据Mapper接口
 * 
 * @author ttjie
 */
@Mapper
public interface EffiTraDataMapper 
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
     * 删除工牌轨迹数据
     * 
     * @param id 工牌轨迹数据主键
     * @return 结果
     */
    public int deleteEffiTraDataById(Long id);

    /**
     * 批量删除工牌轨迹数据
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTraDataByIds(Long[] ids);

    /**
     * 批量插入工牌轨迹数据
     *
     * @param effiTraDataList 批量插入工牌轨迹数据
     * @return 结果
     */
    public int batchInsert(@Param("list") List<EffiTraData> effiTraDataList);

    /**
     * 按设备IMEI + 日期查询轨迹（不分页，按 gps_time 升序）
     *
     * @param imei 设备IMEI
     * @param date 日期 yyyy-MM-dd
     * @return 轨迹点列表
     */
    List<EffiTraData> selectTrackByImeiAndDate(@Param("imei") String imei, @Param("date") String date);
}
