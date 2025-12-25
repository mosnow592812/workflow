package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiBatchLog;

/**
 * 批量操作记录Service接口
 * 
 * @author ttjie
 */
public interface IEffiBatchLogService 
{
    /**
     * 查询批量操作记录
     * 
     * @param operationNo 批量操作记录主键
     * @return 批量操作记录
     */
    public EffiBatchLog selectEffiBatchLogByOperationNo(String operationNo);

    /**
     * 查询批量操作记录列表
     * 
     * @param effiBatchLog 批量操作记录
     * @return 批量操作记录集合
     */
    public List<EffiBatchLog> selectEffiBatchLogList(EffiBatchLog effiBatchLog);

    /**
     * 新增批量操作记录
     * 
     * @param effiBatchLog 批量操作记录
     * @return 结果
     */
    public int insertEffiBatchLog(EffiBatchLog effiBatchLog);

    /**
     * 修改批量操作记录
     * 
     * @param effiBatchLog 批量操作记录
     * @return 结果
     */
    public int updateEffiBatchLog(EffiBatchLog effiBatchLog);

    /**
     * 批量删除批量操作记录
     * 
     * @param operationNos 需要删除的批量操作记录主键集合
     * @return 结果
     */
    public int deleteEffiBatchLogByOperationNos(String[] operationNos);

    /**
     * 删除批量操作记录信息
     * 
     * @param operationNo 批量操作记录主键
     * @return 结果
     */
    public int deleteEffiBatchLogByOperationNo(String operationNo);



}
