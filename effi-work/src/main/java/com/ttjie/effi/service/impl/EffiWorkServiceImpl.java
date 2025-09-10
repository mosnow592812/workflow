package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiWorkMapper;
import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.service.IEffiWorkService;

/**
 * 工作内容Service业务层处理
 * 
 * @author ttjie
 */
public class EffiWorkServiceImpl implements IEffiWorkService
{
    @Autowired
    protected EffiWorkMapper effiWorkMapper;

    /**
     * 查询工作内容
     * 
     * @param id 工作内容主键
     * @return 工作内容
     */
    @Override
    public EffiWork selectEffiWorkById(Long id)
    {
        return effiWorkMapper.selectEffiWorkById(id);
    }

    /**
     * 查询工作内容列表
     * 
     * @param effiWork 工作内容
     * @return 工作内容
     */
    @Override
    public List<EffiWork> selectEffiWorkList(EffiWork effiWork)
    {
        return effiWorkMapper.selectEffiWorkList(effiWork);
    }

    /**
     * 新增工作内容
     * 
     * @param effiWork 工作内容
     * @return 结果
     */
    @Override
    public int insertEffiWork(EffiWork effiWork)
    {
        effiWork.setCreateTime(DateUtils.getNowDate());
        return effiWorkMapper.insertEffiWork(effiWork);
    }

    /**
     * 修改工作内容
     * 
     * @param effiWork 工作内容
     * @return 结果
     */
    @Override
    public int updateEffiWork(EffiWork effiWork)
    {
        effiWork.setUpdateTime(DateUtils.getNowDate());
        return effiWorkMapper.updateEffiWork(effiWork);
    }

    /**
     * 批量删除工作内容
     * 
     * @param ids 需要删除的工作内容主键
     * @return 结果
     */
    @Override
    public int deleteEffiWorkByIds(Long[] ids)
    {
        return effiWorkMapper.deleteEffiWorkByIds(ids);
    }

    /**
     * 删除工作内容信息
     * 
     * @param id 工作内容主键
     * @return 结果
     */
    @Override
    public int deleteEffiWorkById(Long id)
    {
        return effiWorkMapper.deleteEffiWorkById(id);
    }

                        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("effi_type")) {
            return effiWorkMapper.fetcheffi_typeDict();
        }
        else if(table.equals("effi_tq_devices")) {
            return effiWorkMapper.fetcheffi_tq_devicesDict();
        }
        else if(table.equals("effi_tq_fence")) {
            return effiWorkMapper.fetcheffi_tq_fenceDict();
        }
        return null;
    }

}
