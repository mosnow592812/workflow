package com.ruoyi.workflow.service;

import java.util.List;
import com.ruoyi.workflow.domain.WkFence;

/**
 * 围栏数据（图强）Service接口
 * 
 * @author ruoyi
 */
public interface IWkFenceService 
{
    /**
     * 查询围栏数据（图强）
     * 
     * @param id 围栏数据（图强）主键
     * @return 围栏数据（图强）
     */
    public WkFence selectWkFenceById(Long id);

    /**
     * 查询围栏数据（图强）列表
     * 
     * @param wkFence 围栏数据（图强）
     * @return 围栏数据（图强）集合
     */
    public List<WkFence> selectWkFenceList(WkFence wkFence);

    /**
     * 新增围栏数据（图强）
     * 
     * @param wkFence 围栏数据（图强）
     * @return 结果
     */
    public int insertWkFence(WkFence wkFence);

    /**
     * 修改围栏数据（图强）
     * 
     * @param wkFence 围栏数据（图强）
     * @return 结果
     */
    public int updateWkFence(WkFence wkFence);

    /**
     * 批量删除围栏数据（图强）
     * 
     * @param ids 需要删除的围栏数据（图强）主键集合
     * @return 结果
     */
    public int deleteWkFenceByIds(Long[] ids);

    /**
     * 删除围栏数据（图强）信息
     * 
     * @param id 围栏数据（图强）主键
     * @return 结果
     */
    public int deleteWkFenceById(Long id);



}
