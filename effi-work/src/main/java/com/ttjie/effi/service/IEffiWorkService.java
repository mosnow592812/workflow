package com.ttjie.effi.service;

import java.util.List;

import com.ttjie.effi.domain.EffiWork;

/**
 * 工作内容（员工/工种/围栏）Service接口
 *
 * @author ttjie
 */
public interface IEffiWorkService
{
    /**
     * 查询工作内容（员工/工种/围栏）
     *
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 工作内容（员工/工种/围栏）
     */
    public EffiWork selectEffiWorkById(Long id);

    /**
     * 查询工作内容（员工/工种/围栏）列表
     *
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 工作内容（员工/工种/围栏）集合
     */
    public List<EffiWork> selectEffiWorkList(EffiWork effiWork);

    /**
     * 新增工作内容（员工/工种/围栏）
     *
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 结果
     */
    public int insertEffiWork(EffiWork effiWork);

    /**
     * 修改工作内容（员工/工种/围栏）
     *
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 结果
     */
    public int updateEffiWork(EffiWork effiWork);

    /**
     * 批量删除工作内容（员工/工种/围栏）
     *
     * @param ids 需要删除的工作内容（员工/工种/围栏）主键集合
     * @return 结果
     */
    public int deleteEffiWorkByIds(Long[] ids);

    /**
     * 删除工作内容（员工/工种/围栏）信息
     *
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 结果
     */
    public int deleteEffiWorkById(Long id);


    /**
     * 获取字典
     * @param table 表名
     * @return
     */
    java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args);

}
