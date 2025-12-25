package com.ttjie.effi.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiCleanWorkMapper;
import com.ttjie.effi.domain.EffiCleanWork;
import com.ttjie.effi.service.IEffiCleanWorkService;

/**
 * 保洁工作数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiCleanWorkServiceImpl implements IEffiCleanWorkService
{
    @Autowired
    protected EffiCleanWorkMapper effiCleanWorkMapper;

    /**
     * 查询保洁工作数据
     * 
     * @param id 保洁工作数据主键
     * @return 保洁工作数据
     */
    @Override
    public EffiCleanWork selectEffiCleanWorkById(String id)
    {
        return effiCleanWorkMapper.selectEffiCleanWorkById(id);
    }

    /**
     * 查询保洁工作数据列表
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 保洁工作数据
     */
    @Override
    public List<EffiCleanWork> selectEffiCleanWorkList(EffiCleanWork effiCleanWork)
    {
        return effiCleanWorkMapper.selectEffiCleanWorkList(effiCleanWork);
    }

    /**
     * 新增保洁工作数据
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 结果
     */
    @Override
    public int insertEffiCleanWork(EffiCleanWork effiCleanWork)
    {
        return effiCleanWorkMapper.insertEffiCleanWork(effiCleanWork);
    }

    /**
     * 修改保洁工作数据
     * 
     * @param effiCleanWork 保洁工作数据
     * @return 结果
     */
    @Override
    public int updateEffiCleanWork(EffiCleanWork effiCleanWork)
    {
        return effiCleanWorkMapper.updateEffiCleanWork(effiCleanWork);
    }

    /**
     * 批量删除保洁工作数据
     * 
     * @param ids 需要删除的保洁工作数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiCleanWorkByIds(String[] ids)
    {
        return effiCleanWorkMapper.deleteEffiCleanWorkByIds(ids);
    }

    /**
     * 删除保洁工作数据信息
     * 
     * @param id 保洁工作数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiCleanWorkById(String id)
    {
        return effiCleanWorkMapper.deleteEffiCleanWorkById(id);
    }

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("effi_tq_devices")) {
            return effiCleanWorkMapper.fetcheffi_tq_devicesDict();
        }
        return null;
    }

}
