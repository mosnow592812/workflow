package com.ruoyi.workflow.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.workflow.domain.WkWorkNorm;
import com.ruoyi.workflow.mapper.WkWorkMapper;
import com.ruoyi.workflow.domain.WkWork;
import com.ruoyi.workflow.service.IWkWorkService;

/**
 * 工作内容Service业务层处理
 * 
 * @author ruoyi
 */
public class WkWorkServiceImpl implements IWkWorkService
{
    @Autowired
    protected WkWorkMapper wkWorkMapper;

    /**
     * 查询工作内容
     * 
     * @param id 工作内容主键
     * @return 工作内容
     */
    @Override
    public WkWork selectWkWorkById(Long id)
    {
        return wkWorkMapper.selectWkWorkById(id);
    }

    /**
     * 查询工作内容列表
     * 
     * @param wkWork 工作内容
     * @return 工作内容
     */
    @Override
    public List<WkWork> selectWkWorkList(WkWork wkWork)
    {
        return wkWorkMapper.selectWkWorkList(wkWork);
    }

    /**
     * 新增工作内容
     * 
     * @param wkWork 工作内容
     * @return 结果
     */
    @Transactional
    @Override
    public int insertWkWork(WkWork wkWork)
    {
        wkWork.setCreateTime(DateUtils.getNowDate());
        int rows = wkWorkMapper.insertWkWork(wkWork);
        insertWkWorkNorm(wkWork);
        return rows;
    }

    /**
     * 修改工作内容
     * 
     * @param wkWork 工作内容
     * @return 结果
     */
    @Transactional
    @Override
    public int updateWkWork(WkWork wkWork)
    {
        wkWork.setUpdateTime(DateUtils.getNowDate());
        wkWorkMapper.deleteWkWorkNormByWorkId(wkWork.getId());
        insertWkWorkNorm(wkWork);
        return wkWorkMapper.updateWkWork(wkWork);
    }

    /**
     * 批量删除工作内容
     * 
     * @param ids 需要删除的工作内容主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteWkWorkByIds(Long[] ids)
    {
        wkWorkMapper.deleteWkWorkNormByWorkIds(ids);
        return wkWorkMapper.deleteWkWorkByIds(ids);
    }

    /**
     * 删除工作内容信息
     * 
     * @param id 工作内容主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteWkWorkById(Long id)
    {
        wkWorkMapper.deleteWkWorkNormByWorkId(id);
        return wkWorkMapper.deleteWkWorkById(id);
    }

    /**
     * 新增工作指标信息
     * 
     * @param wkWork 工作内容对象
     */
    public void insertWkWorkNorm(WkWork wkWork)
    {
        List<WkWorkNorm> wkWorkNormList = wkWork.getWkWorkNormList();
        Long id = wkWork.getId();
        if (StringUtils.isNotNull(wkWorkNormList))
        {
            List<WkWorkNorm> list = new ArrayList<WkWorkNorm>();
            for (WkWorkNorm wkWorkNorm : wkWorkNormList)
            {
                wkWorkNorm.setWorkId(id);
                list.add(wkWorkNorm);
            }
            if (list.size() > 0)
            {
                wkWorkMapper.batchWkWorkNorm(list);
            }
        }
    }

        
    /**
    * 获取字典
    * @param table 表名
    * @return
    */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("sys_user")) {
            return wkWorkMapper.fetchsys_userDict();
        }
        return null;
    }

}
