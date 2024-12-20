package com.ruoyi.workflow.mapper;

import java.util.List;
import com.ruoyi.workflow.domain.WkWorkTaskNorm;

/**
 * 任务指标结果Mapper接口
 * 
 * @author ruoyi
 */
public interface WkWorkTaskNormMapper 
{
    /**
     * 查询任务指标结果
     * 
     * @param id 任务指标结果主键
     * @return 任务指标结果
     */
    public WkWorkTaskNorm selectWkWorkTaskNormById(Long id);

    /**
     * 查询任务指标结果列表
     * 
     * @param wkWorkTaskNorm 任务指标结果
     * @return 任务指标结果集合
     */
    public List<WkWorkTaskNorm> selectWkWorkTaskNormList(WkWorkTaskNorm wkWorkTaskNorm);

    /**
     * 新增任务指标结果
     * 
     * @param wkWorkTaskNorm 任务指标结果
     * @return 结果
     */
    public int insertWkWorkTaskNorm(WkWorkTaskNorm wkWorkTaskNorm);

    /**
     * 修改任务指标结果
     * 
     * @param wkWorkTaskNorm 任务指标结果
     * @return 结果
     */
    public int updateWkWorkTaskNorm(WkWorkTaskNorm wkWorkTaskNorm);

    /**
     * 删除任务指标结果
     * 
     * @param id 任务指标结果主键
     * @return 结果
     */
    public int deleteWkWorkTaskNormById(Long id);

    /**
     * 批量删除任务指标结果
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteWkWorkTaskNormByIds(Long[] ids);
        
    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select id, title from wk_work_task where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetchwk_work_taskDict();
}
