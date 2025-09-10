package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiCountDevice;

/**
 * 员工角度Service接口
 * 
 * @author ttjie
 */
public interface IEffiCountDeviceService 
{
    /**
     * 查询员工角度
     * 
     * @param id 员工角度主键
     * @return 员工角度
     */
    public EffiCountDevice selectEffiCountDeviceById(Long id);

    /**
     * 查询员工角度列表
     * 
     * @param effiCountDevice 员工角度
     * @return 员工角度集合
     */
    public List<EffiCountDevice> selectEffiCountDeviceList(EffiCountDevice effiCountDevice);

    /**
     * 新增员工角度
     * 
     * @param effiCountDevice 员工角度
     * @return 结果
     */
    public int insertEffiCountDevice(EffiCountDevice effiCountDevice);

    /**
     * 修改员工角度
     * 
     * @param effiCountDevice 员工角度
     * @return 结果
     */
    public int updateEffiCountDevice(EffiCountDevice effiCountDevice);

    /**
     * 批量删除员工角度
     * 
     * @param ids 需要删除的员工角度主键集合
     * @return 结果
     */
    public int deleteEffiCountDeviceByIds(Long[] ids);

    /**
     * 删除员工角度信息
     * 
     * @param id 员工角度主键
     * @return 结果
     */
    public int deleteEffiCountDeviceById(Long id);



}
