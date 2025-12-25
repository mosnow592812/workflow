package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiBatchLogMapper;
import com.ttjie.effi.domain.EffiBatchLog;
import com.ttjie.effi.service.IEffiBatchLogService;

/**
 * 批量操作记录Service业务层处理
 * 
 * @author ttjie
 */
public class EffiBatchLogServiceImpl implements IEffiBatchLogService
{
    @Autowired
    protected EffiBatchLogMapper effiBatchLogMapper;

    /**
     * 查询批量操作记录
     * 
     * @param operationNo 批量操作记录主键
     * @return 批量操作记录
     */
    @Override
    public EffiBatchLog selectEffiBatchLogByOperationNo(String operationNo)
    {
        return effiBatchLogMapper.selectEffiBatchLogByOperationNo(operationNo);
    }

    /**
     * 查询批量操作记录列表
     * 
     * @param effiBatchLog 批量操作记录
     * @return 批量操作记录
     */
    @Override
    public List<EffiBatchLog> selectEffiBatchLogList(EffiBatchLog effiBatchLog)
    {
        return effiBatchLogMapper.selectEffiBatchLogList(effiBatchLog);
    }

    /**
     * 新增批量操作记录
     * 
     * @param effiBatchLog 批量操作记录
     * @return 结果
     */
    @Override
    public int insertEffiBatchLog(EffiBatchLog effiBatchLog)
    {
        effiBatchLog.setCreateTime(DateUtils.getNowDate());
        return effiBatchLogMapper.insertEffiBatchLog(effiBatchLog);
    }

    /**
     * 修改批量操作记录
     * 
     * @param effiBatchLog 批量操作记录
     * @return 结果
     */
    @Override
    public int updateEffiBatchLog(EffiBatchLog effiBatchLog)
    {
        return effiBatchLogMapper.updateEffiBatchLog(effiBatchLog);
    }

    /**
     * 批量删除批量操作记录
     * 
     * @param operationNos 需要删除的批量操作记录主键
     * @return 结果
     */
    @Override
    public int deleteEffiBatchLogByOperationNos(String[] operationNos)
    {
        return effiBatchLogMapper.deleteEffiBatchLogByOperationNos(operationNos);
    }

    /**
     * 删除批量操作记录信息
     * 
     * @param operationNo 批量操作记录主键
     * @return 结果
     */
    @Override
    public int deleteEffiBatchLogByOperationNo(String operationNo)
    {
        return effiBatchLogMapper.deleteEffiBatchLogByOperationNo(operationNo);
    }



}
