package com.ttjie.effi.service.impl;

import java.util.Collection;
import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTraDataMapper;
import com.ttjie.effi.domain.EffiTraData;
import com.ttjie.effi.service.IEffiTraDataService;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

/**
 * 工牌轨迹数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTraDataServiceImpl implements IEffiTraDataService
{
    @Autowired
    protected EffiTraDataMapper effiTraDataMapper;

    /**
     * 查询工牌轨迹数据
     * 
     * @param id 工牌轨迹数据主键
     * @return 工牌轨迹数据
     */
    @Override
    public EffiTraData selectEffiTraDataById(Long id)
    {
        return effiTraDataMapper.selectEffiTraDataById(id);
    }

    /**
     * 查询工牌轨迹数据列表
     * 
     * @param effiTraData 工牌轨迹数据
     * @return 工牌轨迹数据
     */
    @Override
    public List<EffiTraData> selectEffiTraDataList(EffiTraData effiTraData)
    {
        return effiTraDataMapper.selectEffiTraDataList(effiTraData);
    }

    /**
     * 新增工牌轨迹数据
     * 
     * @param effiTraData 工牌轨迹数据
     * @return 结果
     */
    @Override
    public int insertEffiTraData(EffiTraData effiTraData)
    {
        effiTraData.setCreateTime(DateUtils.getNowDate());
        return effiTraDataMapper.insertEffiTraData(effiTraData);
    }

    /**
     * 修改工牌轨迹数据
     * 
     * @param effiTraData 工牌轨迹数据
     * @return 结果
     */
    @Override
    public int updateEffiTraData(EffiTraData effiTraData)
    {
        return effiTraDataMapper.updateEffiTraData(effiTraData);
    }

    /**
     * 批量删除工牌轨迹数据
     * 
     * @param ids 需要删除的工牌轨迹数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraDataByIds(Long[] ids)
    {
        return effiTraDataMapper.deleteEffiTraDataByIds(ids);
    }

    /**
     * 删除工牌轨迹数据信息
     * 
     * @param id 工牌轨迹数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraDataById(Long id)
    {
        return effiTraDataMapper.deleteEffiTraDataById(id);
    }

    /**
     * 批量插入工牌轨迹数据
     *
     * @param effiTraDataList 批量插入工牌轨迹数据
     * @return 结果
     */
    @Override
    @Transactional
    public int batchInsert(List<EffiTraData> effiTraDataList) {
        return effiTraDataMapper.batchInsert(effiTraDataList);
    }

    /**
     * 按设备IMEI + 日期查询轨迹（不分页，按 gps_time 升序）
     */
    @Override
    public List<EffiTraData> selectTrackByImeiAndDate(String imei, String date) {
        return effiTraDataMapper.selectTrackByImeiAndDate(imei, date);
    }

}
