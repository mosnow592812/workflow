package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.util.Date;

/**
 * 日常告警汇总查询参数 DTO
 *
 * @author ttjie
 */
public class DailyAlarmQueryDTO {

    /** 统计开始日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date startDate;

    /** 统计结束日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date endDate;

    /** 员工姓名（模糊查询） */
    private String nickName;

    /** 任务ID（可选） */
    private String taskId;

    /** 午休配置ID（为空取默认） */
    private Long restConfigId;

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public String getNickName() { return nickName; }
    public void setNickName(String nickName) { this.nickName = nickName; }

    public String getTaskId() { return taskId; }
    public void setTaskId(String taskId) { this.taskId = taskId; }

    public Long getRestConfigId() { return restConfigId; }
    public void setRestConfigId(Long restConfigId) { this.restConfigId = restConfigId; }
}
