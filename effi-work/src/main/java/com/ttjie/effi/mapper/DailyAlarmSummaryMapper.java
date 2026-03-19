package com.ttjie.effi.mapper;

import com.ttjie.effi.vo.DailyAlarmSummaryVO;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

/**
 * 日常告警汇总 Mapper
 *
 * @author ttjie
 */
public interface DailyAlarmSummaryMapper {

    /**
     * 查询日期范围内每个员工各子任务的告警次数和停留时长汇总
     */
    List<DailyAlarmSummaryVO> selectDailySummaryList(
            @Param("startTime")  Date startTime,
            @Param("endTime")    Date endTime,
            @Param("nickName")   String nickName,
            @Param("taskId")     String taskId,
            @Param("workStart")  String workStart,
            @Param("workEnd")    String workEnd,
            @Param("restStart")  String restStart,
            @Param("restEnd")    String restEnd
    );
}
