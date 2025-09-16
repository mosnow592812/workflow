package com.ttjie.effi.mapper;

import java.util.List;
import com.ttjie.effi.domain.EffiCountType;
import org.apache.ibatis.annotations.Mapper;

/**
 * 工种角度Mapper接口
 * 
 * @author ttjie
 */
@Mapper
public interface EffiCountTypeMapper 
{
    /**
     * 查询工种角度
     * 
     * @param id 工种角度主键
     * @return 工种角度
     */
    public EffiCountType selectEffiCountTypeById(Long id);

    /**
     * 查询工种角度列表
     * 
     * @param effiCountType 工种角度
     * @return 工种角度集合
     */
    public List<EffiCountType> selectEffiCountTypeList(EffiCountType effiCountType);

    /**
     * 新增工种角度
     * 
     * @param effiCountType 工种角度
     * @return 结果
     */
    public int insertEffiCountType(EffiCountType effiCountType);

    /**
     * 修改工种角度
     * 
     * @param effiCountType 工种角度
     * @return 结果
     */
    public int updateEffiCountType(EffiCountType effiCountType);

    /**
     * 删除工种角度
     * 
     * @param id 工种角度主键
     * @return 结果
     */
    public int deleteEffiCountTypeById(Long id);

    /**
     * 批量删除工种角度
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEffiCountTypeByIds(Long[] ids);
}
