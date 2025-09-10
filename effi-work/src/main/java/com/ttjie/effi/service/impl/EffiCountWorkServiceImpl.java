package com.ttjie.effi.service.impl;

import java.util.List;
import com.ttjie.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiCountWorkMapper;
import com.ttjie.effi.domain.EffiCountWork;
import com.ttjie.effi.service.IEffiCountWorkService;

/**
 * 工作角度Service业务层处理
 * 
 * @author ttjie
 */
public class EffiCountWorkServiceImpl implements IEffiCountWorkService
{
    @Autowired
    protected EffiCountWorkMapper effiCountWorkMapper;

    /**
     * 查询工作角度
     * 
     * @param id 工作角度主键
     * @return 工作角度
     */
    @Override
    public EffiCountWork selectEffiCountWorkById(Long id)
    {
        return effiCountWorkMapper.selectEffiCountWorkById(id);
    }

    /**
     * 查询工作角度列表
     * 
     * @param effiCountWork 工作角度
     * @return 工作角度
     */
    @Override
    public List<EffiCountWork> selectEffiCountWorkList(EffiCountWork effiCountWork)
    {
        return effiCountWorkMapper.selectEffiCountWorkList(effiCountWork);
    }

    /**
     * 新增工作角度
     * 
     * @param effiCountWork 工作角度
     * @return 结果
     */
    @Override
    public int insertEffiCountWork(EffiCountWork effiCountWork)
    {
        effiCountWork.setCreateTime(DateUtils.getNowDate());
        return effiCountWorkMapper.insertEffiCountWork(effiCountWork);
    }

    /**
     * 修改工作角度
     * 
     * @param effiCountWork 工作角度
     * @return 结果
     */
    @Override
    public int updateEffiCountWork(EffiCountWork effiCountWork)
    {
        effiCountWork.setUpdateTime(DateUtils.getNowDate());
        return effiCountWorkMapper.updateEffiCountWork(effiCountWork);
    }

    /**
     * 批量删除工作角度
     * 
     * @param ids 需要删除的工作角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountWorkByIds(Long[] ids)
    {
        return effiCountWorkMapper.deleteEffiCountWorkByIds(ids);
    }

    /**
     * 删除工作角度信息
     * 
     * @param id 工作角度主键
     * @return 结果
     */
    @Override
    public int deleteEffiCountWorkById(Long id)
    {
        return effiCountWorkMapper.deleteEffiCountWorkById(id);
    }



}
