package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTraTrip;
import com.ttjie.effi.dto.QueryTripDTO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 工牌行程数据Mapper接口
 * 
 * @author ttjie
 */
@Mapper
public interface EffiTraTripMapper 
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
     * 删除工牌行程数据
     * 
     * @param id 工牌行程数据主键
     * @return 结果
     */
    public int deleteEffiTraTripById(Long id);

    /**
     * 批量删除工牌行程数据
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTraTripByIds(Long[] ids);

    public List<EffiTraTrip> queryTripData(QueryTripDTO queryTripDTO);
}
