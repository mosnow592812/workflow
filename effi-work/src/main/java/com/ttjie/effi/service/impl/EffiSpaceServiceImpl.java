package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiSpaceMapper;
import com.ttjie.effi.domain.EffiSpace;
import com.ttjie.effi.service.IEffiSpaceService;

/**
 * 工作场地Service业务层处理
 * 
 * @author ttjie
 */
public class EffiSpaceServiceImpl implements IEffiSpaceService
{
    @Autowired
    protected EffiSpaceMapper effiSpaceMapper;

    /**
     * 查询工作场地
     * 
     * @param id 工作场地主键
     * @return 工作场地
     */
    @Override
    public EffiSpace selectEffiSpaceById(Long id)
    {
        return effiSpaceMapper.selectEffiSpaceById(id);
    }

    /**
     * 查询工作场地列表
     * 
     * @param effiSpace 工作场地
     * @return 工作场地
     */
    @Override
    public List<EffiSpace> selectEffiSpaceList(EffiSpace effiSpace)
    {
        return effiSpaceMapper.selectEffiSpaceList(effiSpace);
    }

    /**
     * 新增工作场地
     * 
     * @param effiSpace 工作场地
     * @return 结果
     */
    @Override
    public int insertEffiSpace(EffiSpace effiSpace)
    {
        effiSpace.setCreateTime(DateUtils.getNowDate());
        return effiSpaceMapper.insertEffiSpace(effiSpace);
    }

    /**
     * 修改工作场地
     * 
     * @param effiSpace 工作场地
     * @return 结果
     */
    @Override
    public int updateEffiSpace(EffiSpace effiSpace)
    {
        effiSpace.setUpdateTime(DateUtils.getNowDate());
        return effiSpaceMapper.updateEffiSpace(effiSpace);
    }

    /**
     * 批量删除工作场地
     * 
     * @param ids 需要删除的工作场地主键
     * @return 结果
     */
    @Override
    public int deleteEffiSpaceByIds(Long[] ids)
    {
        return effiSpaceMapper.deleteEffiSpaceByIds(ids);
    }

    /**
     * 删除工作场地信息
     * 
     * @param id 工作场地主键
     * @return 结果
     */
    @Override
    public int deleteEffiSpaceById(Long id)
    {
        return effiSpaceMapper.deleteEffiSpaceById(id);
    }

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("effi_tq_fence")) {
            return effiSpaceMapper.fetcheffi_tq_fenceDict();
        }
        return null;
    }

}
