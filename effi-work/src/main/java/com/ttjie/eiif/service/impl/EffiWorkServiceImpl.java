package com.ttjie.eiif.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.eiif.mapper.EffiWorkMapper;
import com.ttjie.eiif.domain.EffiWork;
import com.ttjie.eiif.service.IEffiWorkService;

/**
 * 工作内容（员工/工种/围栏）Service业务层处理
 * 
 * @author ttjie
 */
public class EffiWorkServiceImpl implements IEffiWorkService
{
    @Autowired
    protected EffiWorkMapper effiWorkMapper;

    /**
     * 查询工作内容（员工/工种/围栏）
     * 
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 工作内容（员工/工种/围栏）
     */
    @Override
    public EffiWork selectEffiWorkById(Long id)
    {
        return effiWorkMapper.selectEffiWorkById(id);
    }

    /**
     * 查询工作内容（员工/工种/围栏）列表
     * 
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 工作内容（员工/工种/围栏）
     */
    @Override
    public List<EffiWork> selectEffiWorkList(EffiWork effiWork)
    {
        return effiWorkMapper.selectEffiWorkList(effiWork);
    }

    /**
     * 新增工作内容（员工/工种/围栏）
     * 
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 结果
     */
    @Override
    public int insertEffiWork(EffiWork effiWork)
    {
        effiWork.setCreateTime(DateUtils.getNowDate());
        return effiWorkMapper.insertEffiWork(effiWork);
    }

    /**
     * 修改工作内容（员工/工种/围栏）
     * 
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 结果
     */
    @Override
    public int updateEffiWork(EffiWork effiWork)
    {
        effiWork.setUpdateTime(DateUtils.getNowDate());
        return effiWorkMapper.updateEffiWork(effiWork);
    }

    /**
     * 批量删除工作内容（员工/工种/围栏）
     * 
     * @param ids 需要删除的工作内容（员工/工种/围栏）主键
     * @return 结果
     */
    @Override
    public int deleteEffiWorkByIds(Long[] ids)
    {
        return effiWorkMapper.deleteEffiWorkByIds(ids);
    }

    /**
     * 删除工作内容（员工/工种/围栏）信息
     * 
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 结果
     */
    @Override
    public int deleteEffiWorkById(Long id)
    {
        return effiWorkMapper.deleteEffiWorkById(id);
    }



}
