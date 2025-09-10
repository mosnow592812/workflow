package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiCountWork;

/**
 * 工作角度Service接口
 * 
 * @author ttjie
 */
public interface IEffiCountWorkService 
{
    /**
     * 查询工作角度
     * 
     * @param id 工作角度主键
     * @return 工作角度
     */
    public EffiCountWork selectEffiCountWorkById(Long id);

    /**
     * 查询工作角度列表
     * 
     * @param effiCountWork 工作角度
     * @return 工作角度集合
     */
    public List<EffiCountWork> selectEffiCountWorkList(EffiCountWork effiCountWork);

    /**
     * 新增工作角度
     * 
     * @param effiCountWork 工作角度
     * @return 结果
     */
    public int insertEffiCountWork(EffiCountWork effiCountWork);

    /**
     * 修改工作角度
     * 
     * @param effiCountWork 工作角度
     * @return 结果
     */
    public int updateEffiCountWork(EffiCountWork effiCountWork);

    /**
     * 批量删除工作角度
     * 
     * @param ids 需要删除的工作角度主键集合
     * @return 结果
     */
    public int deleteEffiCountWorkByIds(Long[] ids);

    /**
     * 删除工作角度信息
     * 
     * @param id 工作角度主键
     * @return 结果
     */
    public int deleteEffiCountWorkById(Long id);



}
