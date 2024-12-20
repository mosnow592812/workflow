package com.ruoyi.workflow.mapper;

import java.util.List;
import com.ruoyi.workflow.domain.WkWorkNorm;

/**
 * 工作指标Mapper接口
 * 
 * @author ruoyi
 */
public interface WkWorkNormMapper 
{
    /**
     * 查询工作指标
     * 
     * @param id 工作指标主键
     * @return 工作指标
     */
    public WkWorkNorm selectWkWorkNormById(Long id);

    /**
     * 查询工作指标列表
     * 
     * @param wkWorkNorm 工作指标
     * @return 工作指标集合
     */
    public List<WkWorkNorm> selectWkWorkNormList(WkWorkNorm wkWorkNorm);

    /**
     * 新增工作指标
     * 
     * @param wkWorkNorm 工作指标
     * @return 结果
     */
    public int insertWkWorkNorm(WkWorkNorm wkWorkNorm);

    /**
     * 修改工作指标
     * 
     * @param wkWorkNorm 工作指标
     * @return 结果
     */
    public int updateWkWorkNorm(WkWorkNorm wkWorkNorm);

    /**
     * 删除工作指标
     * 
     * @param id 工作指标主键
     * @return 结果
     */
    public int deleteWkWorkNormById(Long id);

    /**
     * 批量删除工作指标
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteWkWorkNormByIds(Long[] ids);
        
    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select id, title from wk_work where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetchwk_workDict();
}
