package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTraStop;

/**
 * 工牌轨迹停留数据Service接口
 * 
 * @author ttjie
 */
public interface IEffiTraStopService 
{
    /**
     * 查询工牌轨迹停留数据
     * 
     * @param id 工牌轨迹停留数据主键
     * @return 工牌轨迹停留数据
     */
    public EffiTraStop selectEffiTraStopById(Long id);

    /**
     * 查询工牌轨迹停留数据列表
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 工牌轨迹停留数据集合
     */
    public List<EffiTraStop> selectEffiTraStopList(EffiTraStop effiTraStop);

    /**
     * 新增工牌轨迹停留数据
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 结果
     */
    public int insertEffiTraStop(EffiTraStop effiTraStop);

    /**
     * 修改工牌轨迹停留数据
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 结果
     */
    public int updateEffiTraStop(EffiTraStop effiTraStop);

    /**
     * 批量删除工牌轨迹停留数据
     * 
     * @param ids 需要删除的工牌轨迹停留数据主键集合
     * @return 结果
     */
    public int deleteEffiTraStopByIds(Long[] ids);

    /**
     * 删除工牌轨迹停留数据信息
     * 
     * @param id 工牌轨迹停留数据主键
     * @return 结果
     */
    public int deleteEffiTraStopById(Long id);

    /**
     * 查询当日工作停留数据
     * @param id
     * @return
     */
    public List<EffiTraStop> queryStopData(Long id);
}
