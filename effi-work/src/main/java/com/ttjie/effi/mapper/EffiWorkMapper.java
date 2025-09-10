package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiWork;

/**
 * 工作内容Mapper接口
 * 
 * @author ttjie
 */
public interface EffiWorkMapper 
{
    /**
     * 查询工作内容
     * 
     * @param id 工作内容主键
     * @return 工作内容
     */
    public EffiWork selectEffiWorkById(Long id);

    /**
     * 查询工作内容列表
     * 
     * @param effiWork 工作内容
     * @return 工作内容集合
     */
    public List<EffiWork> selectEffiWorkList(EffiWork effiWork);

    /**
     * 新增工作内容
     * 
     * @param effiWork 工作内容
     * @return 结果
     */
    public int insertEffiWork(EffiWork effiWork);

    /**
     * 修改工作内容
     * 
     * @param effiWork 工作内容
     * @return 结果
     */
    public int updateEffiWork(EffiWork effiWork);

    /**
     * 删除工作内容
     * 
     * @param id 工作内容主键
     * @return 结果
     */
    public int deleteEffiWorkById(Long id);

    /**
     * 批量删除工作内容
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiWorkByIds(Long[] ids);
                            /**
    * 获取表字典数据 可能要添加数据权限？
    * @return
    */
    @org.apache.ibatis.annotations.Select("select id, title from effi_type where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_typeDict();
    /**
    * 获取表字典数据 可能要添加数据权限？
    * @return
    */
    @org.apache.ibatis.annotations.Select("select id, device_name from effi_tq_devices where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_tq_devicesDict();
    /**
    * 获取表字典数据 可能要添加数据权限？
    * @return
    */
    @org.apache.ibatis.annotations.Select("select fence_id, fence_name from effi_tq_fence where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_tq_fenceDict();
}
