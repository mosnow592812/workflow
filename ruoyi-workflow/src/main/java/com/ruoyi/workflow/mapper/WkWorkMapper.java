package com.ruoyi.workflow.mapper;

import java.util.List;
import com.ruoyi.workflow.domain.WkWork;
import com.ruoyi.workflow.domain.WkWorkNorm;
import org.apache.ibatis.annotations.ResultType;
import org.apache.ibatis.annotations.Select;

/**
 * 工作内容Mapper接口
 * 
 * @author ruoyi
 */
public interface WkWorkMapper 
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
     * 删除工作内容
     * 
     * @param id 工作内容主键
     * @return 结果
     */
    public int deleteWkWorkById(Long id);

    /**
     * 批量删除工作内容
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteWkWorkByIds(Long[] ids);

    /**
     * 批量删除工作指标
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteWkWorkNormByWorkIds(Long[] ids);
    
    /**
     * 批量新增工作指标
     * 
     * @param wkWorkNormList 工作指标列表
     * @return 结果
     */
    public int batchWkWorkNorm(List<WkWorkNorm> wkWorkNormList);
    

    /**
     * 通过工作内容主键删除工作指标信息
     * 
     * @param id 工作内容ID
     * @return 结果
     */
    public int deleteWkWorkNormByWorkId(Long id);
        
    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select user_id, nick_name from sys_user where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetchsys_userDict();
}
