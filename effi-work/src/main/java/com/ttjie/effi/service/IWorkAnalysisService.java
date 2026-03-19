package com.ttjie.effi.service;

import com.ttjie.effi.dto.WorkAnalysisQueryDTO;
import com.ttjie.effi.vo.WorkAnalysisVO;
import java.util.List;

/**
 * 员工工作分析 Service 接口
 */
public interface IWorkAnalysisService {

    /**
     * 查询员工工作分析数据
     *
     * @param query 查询参数（时间范围、员工、围栏、工作ID、午休配置ID）
     * @return 分析结果列表
     */
    List<WorkAnalysisVO> queryAnalysis(WorkAnalysisQueryDTO query);
}
