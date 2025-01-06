package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.workflow.mapper.WkFenceMapper;
import com.ruoyi.workflow.domain.WkFence;
import com.ruoyi.workflow.service.IWkFenceService;

/**
 * 围栏数据（图强）Service业务层处理
 * 
 * @author ruoyi
 */
public class WkFenceServiceImpl implements IWkFenceService
{
    @Autowired
    protected WkFenceMapper wkFenceMapper;

    /**
     * 查询围栏数据（图强）
     * 
     * @param id 围栏数据（图强）主键
     * @return 围栏数据（图强）
     */
    @Override
    public WkFence selectWkFenceById(Long id)
    {
        return wkFenceMapper.selectWkFenceById(id);
    }

    /**
     * 查询围栏数据（图强）列表
     * 
     * @param wkFence 围栏数据（图强）
     * @return 围栏数据（图强）
     */
    @Override
    public List<WkFence> selectWkFenceList(WkFence wkFence)
    {
        return wkFenceMapper.selectWkFenceList(wkFence);
    }

    /**
     * 新增围栏数据（图强）
     * 
     * @param wkFence 围栏数据（图强）
     * @return 结果
     */
    @Override
    public int insertWkFence(WkFence wkFence)
    {
        wkFence.setCreateTime(DateUtils.getNowDate());
        return wkFenceMapper.insertWkFence(wkFence);
    }

    /**
     * 修改围栏数据（图强）
     * 
     * @param wkFence 围栏数据（图强）
     * @return 结果
     */
    @Override
    public int updateWkFence(WkFence wkFence)
    {
        return wkFenceMapper.updateWkFence(wkFence);
    }

    /**
     * 批量删除围栏数据（图强）
     * 
     * @param ids 需要删除的围栏数据（图强）主键
     * @return 结果
     */
    @Override
    public int deleteWkFenceByIds(Long[] ids)
    {
        return wkFenceMapper.deleteWkFenceByIds(ids);
    }

    /**
     * 删除围栏数据（图强）信息
     * 
     * @param id 围栏数据（图强）主键
     * @return 结果
     */
    @Override
    public int deleteWkFenceById(Long id)
    {
        return wkFenceMapper.deleteWkFenceById(id);
    }



}
