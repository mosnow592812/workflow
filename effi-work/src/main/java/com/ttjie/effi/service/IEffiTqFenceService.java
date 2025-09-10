package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTqFence;

/**
 * 围栏数据Service接口
 * 
 * @author ttjie
 */
public interface IEffiTqFenceService 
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
     * 批量删除围栏数据
     * 
     * @param ids 需要删除的围栏数据主键集合
     * @return 结果
     */
    public int deleteEffiTqFenceByIds(Long[] ids);

    /**
     * 删除围栏数据信息
     * 
     * @param id 围栏数据主键
     * @return 结果
     */
    public int deleteEffiTqFenceById(Long id);



}
