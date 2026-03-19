package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiSpace;
import org.apache.ibatis.annotations.Mapper;

/**
 * 工作场地Mapper接口
 * 
 * @author ttjie
 */
@Mapper
public interface EffiSpaceMapper 
{
    public List<EffiSpace> selectListByIds(String ids);

    /**
     * 查询工作场地
     * 
     * @param id 工作场地主键
     * @return 工作场地
     */
    public EffiSpace selectEffiSpaceById(Long id);

    /**
     * 查询工作场地列表
     * 
     * @param effiSpace 工作场地
     * @return 工作场地集合
     */
    public List<EffiSpace> selectEffiSpaceList(EffiSpace effiSpace);

    /**
     * 新增工作场地
     * 
     * @param effiSpace 工作场地
     * @return 结果
     */
    public int insertEffiSpace(EffiSpace effiSpace);

    /**
     * 修改工作场地
     * 
     * @param effiSpace 工作场地
     * @return 结果
     */
    public int updateEffiSpace(EffiSpace effiSpace);

    /**
     * 删除工作场地
     * 
     * @param id 工作场地主键
     * @return 结果
     */
    public int deleteEffiSpaceById(Long id);

    /**
     * 批量删除工作场地
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiSpaceByIds(Long[] ids);
            /**
    * 获取表字典数据 可能要添加数据权限？
    * @return
    */
    @org.apache.ibatis.annotations.Select("select id, fence_name,fence_id from effi_tq_fence where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_tq_fenceDict();
}
