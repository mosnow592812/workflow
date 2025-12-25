package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiCleanWork;

/**
 * 保洁工作数据Mapper接口
 * 
 * @author ttjie
 */
public interface EffiCleanWorkMapper 
{
    /**
     * 查询保洁工作数据
     * 
     * @param id 保洁工作数据主键
     * @return 保洁工作数据
     */
    public EffiCleanWork selectEffiCleanWorkById(String id);

    /**
     * 查询保洁工作数据列表
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 保洁工作数据集合
     */
    public List<EffiCleanWork> selectEffiCleanWorkList(EffiCleanWork effiCleanWork);

    /**
     * 新增保洁工作数据
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 结果
     */
    public int insertEffiCleanWork(EffiCleanWork effiCleanWork);

    /**
     * 修改保洁工作数据
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 结果
     */
    public int updateEffiCleanWork(EffiCleanWork effiCleanWork);

    /**
     * 删除保洁工作数据
     * 
     * @param id 保洁工作数据主键
     * @return 结果
     */
    public int deleteEffiCleanWorkById(String id);

    /**
     * 批量删除保洁工作数据
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiCleanWorkByIds(String[] ids);
            /**
    * 获取表字典数据 可能要添加数据权限？
    * @return
    */
    @org.apache.ibatis.annotations.Select("select imei, device_name from effi_tq_devices where del_flag=0")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    List<java.util.Map<String, Object>> fetcheffi_tq_devicesDict();
}
