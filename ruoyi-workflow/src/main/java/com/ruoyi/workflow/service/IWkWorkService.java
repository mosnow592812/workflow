package com.ruoyi.workflow.service;

import java.util.List;
import com.ruoyi.workflow.domain.WkWork;

/**
 * 工作内容Service接口
 * 
 * @author ruoyi
 */
public interface IWkWorkService 
{
    /**
     * 查询工作内容
     * 
     * @param id 工作内容主键
     * @return 工作内容
     */
    public WkWork selectWkWorkById(Long id);

    /**
     * 查询工作内容列表
     * 
     * @param wkWork 工作内容
     * @return 工作内容集合
     */
    public List<WkWork> selectWkWorkList(WkWork wkWork);

    /**
     * 新增工作内容
     * 
     * @param wkWork 工作内容
     * @return 结果
     */
    public int insertWkWork(WkWork wkWork);

    /**
     * 修改工作内容
     * 
     * @param wkWork 工作内容
     * @return 结果
     */
    public int updateWkWork(WkWork wkWork);

    /**
     * 批量删除工作内容
     * 
     * @param ids 需要删除的工作内容主键集合
     * @return 结果
     */
    public int deleteWkWorkByIds(Long[] ids);

    /**
     * 删除工作内容信息
     * 
     * @param id 工作内容主键
     * @return 结果
     */
    public int deleteWkWorkById(Long id);

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args);

}
