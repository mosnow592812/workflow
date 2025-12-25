package com.ttjie.effi.mapper;

import java.util.List;

import com.ttjie.effi.domain.EffiWork;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 工作内容（员工/工种/围栏）Mapper接口
 *
 * @author ttjie
 */
@Mapper
public interface EffiWorkMapper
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
     * 删除工作内容（员工/工种/围栏）
     *
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 结果
     */
    public int deleteEffiWorkById(Long id);

    /**
     * 批量删除工作内容（员工/工种/围栏）
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiWorkByIds(Long[] ids);

    /**
     * 更新工作状态
     * @param id
     */
    public void updateWorkToFinshed(Long id);

    public EffiWork queryLastWork();

    public void batchInsert(@Param("workList") List<EffiWork> workList);

    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select id, title from effi_type")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_typeDict();
    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select id, device_name from effi_tq_devices")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_tq_devicesDict();
    /**
     * 获取表字典数据 可能要添加数据权限？
     * @return
     */
    @org.apache.ibatis.annotations.Select("select fence_id, fence_name from effi_tq_fence")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_tq_fenceDict();

    @org.apache.ibatis.annotations.Select("select id, title,fence_id from effi_space")
    @org.apache.ibatis.annotations.ResultType(java.util.Map.class)
    java.util.List<java.util.Map<String, Object>> fetcheffi_tq_spaceDict();
}
