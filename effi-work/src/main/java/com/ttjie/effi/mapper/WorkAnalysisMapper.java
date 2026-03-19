package com.ttjie.effi.mapper;

import com.ttjie.effi.vo.FenceAlarmVO;
import com.ttjie.effi.vo.WorkAnalysisVO;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

/**
 * 员工工作分析 Mapper
 */
public interface WorkAnalysisMapper {

    /**
     * 主查询：基础信息 + 进出围栏次数
     */
    List<WorkAnalysisVO> selectAnalysisList(
            @Param("startTime")  Date startTime,
            @Param("endTime")    Date endTime,
            @Param("imei")       String imei,
            @Param("deviceName") String deviceName,
            @Param("fenceName")  String fenceName,
            @Param("taskId")     String taskId,
            @Param("restStart") String restStart,
            @Param("restEnd")   String restEnd,
            @Param("workStart")  String workStart,
            @Param("workEnd")    String workEnd
    );

    /**
     * 查询指定 imei 列表在时间范围内的围栏进出告警明细
     * 用于 Java 层计算首次进入~最后离开的工作时长
     */
    List<FenceAlarmVO> selectFenceAlarms(
            @Param("imeis")     List<String> imeis,
            @Param("startTime") Date startTime,
            @Param("endTime")   Date endTime,
            @Param("workStart") String workStart,
            @Param("workEnd")   String workEnd
    );
}

