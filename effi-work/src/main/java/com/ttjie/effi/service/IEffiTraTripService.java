package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTraTrip;

/**
 * 工牌行程数据Service接口
 * 
 * @author ttjie
 */
public interface IEffiTraTripService 
{
    /**
     * 查询工牌行程数据
     * 
     * @param id 工牌行程数据主键
     * @return 工牌行程数据
     */
    public EffiTraTrip selectEffiTraTripById(Long id);

    /**
     * 查询工牌行程数据列表
     * 
     * @param effiTraTrip 工牌行程数据
     * @return 工牌行程数据集合
     */
    public List<EffiTraTrip> selectEffiTraTripList(EffiTraTrip effiTraTrip);

    /**
     * 新增工牌行程数据
     * 
     * @param effiTraTrip 工牌行程数据
     * @return 结果
     */
    public int insertEffiTraTrip(EffiTraTrip effiTraTrip);

    /**
     * 修改工牌行程数据
     * 
     * @param effiTraTrip 工牌行程数据
     * @return 结果
     */
    public int updateEffiTraTrip(EffiTraTrip effiTraTrip);

    /**
     * 批量删除工牌行程数据
     * 
     * @param ids 需要删除的工牌行程数据主键集合
     * @return 结果
     */
    public int deleteEffiTraTripByIds(Long[] ids);

    /**
     * 删除工牌行程数据信息
     * 
     * @param id 工牌行程数据主键
     * @return 结果
     */
    public int deleteEffiTraTripById(Long id);

    /**
     * 查询当前工作行程数据
     * @param id
     * @return
     */
    public List<EffiTraTrip> queryTripData(Long id);

}
