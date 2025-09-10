package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiCountSpace;

/**
 * 场地角度Service接口
 * 
 * @author ttjie
 */
public interface IEffiCountSpaceService 
{
    /**
     * 查询场地角度
     * 
     * @param id 场地角度主键
     * @return 场地角度
     */
    public EffiCountSpace selectEffiCountSpaceById(Long id);

    /**
     * 查询场地角度列表
     * 
     * @param effiCountSpace 场地角度
     * @return 场地角度集合
     */
    public List<EffiCountSpace> selectEffiCountSpaceList(EffiCountSpace effiCountSpace);

    /**
     * 新增场地角度
     * 
     * @param effiCountSpace 场地角度
     * @return 结果
     */
    public int insertEffiCountSpace(EffiCountSpace effiCountSpace);

    /**
     * 修改场地角度
     * 
     * @param effiCountSpace 场地角度
     * @return 结果
     */
    public int updateEffiCountSpace(EffiCountSpace effiCountSpace);

    /**
     * 批量删除场地角度
     * 
     * @param ids 需要删除的场地角度主键集合
     * @return 结果
     */
    public int deleteEffiCountSpaceByIds(Long[] ids);

    /**
     * 删除场地角度信息
     * 
     * @param id 场地角度主键
     * @return 结果
     */
    public int deleteEffiCountSpaceById(Long id);



}
