package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiTqFence;
import org.apache.ibatis.annotations.Mapper;

/**
 * 围栏数据Mapper接口
 * 
 * @author ttjie
 */
@Mapper
public interface EffiTqFenceMapper 
{
    /**
     * 查询围栏数据
     * 
     * @param id 围栏数据主键
     * @return 围栏数据
     */
    public EffiTqFence selectEffiTqFenceById(Long id);

    /**
     * 查询围栏数据列表
     * 
     * @param effiTqFence 围栏数据
     * @return 围栏数据集合
     */
    public List<EffiTqFence> selectEffiTqFenceList(EffiTqFence effiTqFence);

    /**
     * 新增围栏数据
     * 
     * @param effiTqFence 围栏数据
     * @return 结果
     */
    public int insertEffiTqFence(EffiTqFence effiTqFence);

    /**
     * 修改围栏数据
     * 
     * @param effiTqFence 围栏数据
     * @return 结果
     */
    public int updateEffiTqFence(EffiTqFence effiTqFence);

    /**
     * 删除围栏数据
     * 
     * @param id 围栏数据主键
     * @return 结果
     */
    public int deleteEffiTqFenceById(Long id);

    /**
     * 批量删除围栏数据
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiTqFenceByIds(Long[] ids);

    /**
     * 根据fenceId查询围栏数据
     * @param fenceId
     * @return
     */
    public EffiTqFence selectEffiTqFenceByFenceId(String fenceId);
}
