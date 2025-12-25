package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.ttjie.common.annotation.Excel;

import java.util.Date;
import java.util.List;

public class EffiTaskWorkDTO {
    /** ID */
    @Excel(name = "ID")
    private String taskId;
    /** 任务名称 */
    @Excel(name = "任务名称")
    private String taskName;
    /** 工作区域 */
    @Excel(name = "工作区域")
    private String taskSpaceId;
    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;
    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;
    //workMap = [{title:'松土',user:[{userId:1,nickName:'绿化'},{userId:1,nickName:'绿化'}]}]
    private List<workMapDTO> workMap;

    public String getTaskId() {
        return taskId;
    }

    public void setTaskId(String taskId) {
        this.taskId = taskId;
    }

    public String getTaskName() {
        return taskName;
    }

    public void setTaskName(String taskName) {
        this.taskName = taskName;
    }

    public String getTaskSpaceId() {
        return taskSpaceId;
    }

    public void setTaskSpaceId(String taskSpaceId) {
        this.taskSpaceId = taskSpaceId;
    }

    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getEndTime() {
        return endTime;
    }

    public void setEndTime(Date endTime) {
        this.endTime = endTime;
    }

    public List<workMapDTO> getWorkMap() {
        return workMap;
    }

    public void setWorkMap(List<workMapDTO> workMap) {
        this.workMap = workMap;
    }

    @Override
    public String toString() {
        return "EffiTaskWorkDTO{" +
                "taskId=" + taskId +
                ", taskName='" + taskName + '\'' +
                ", taskSpaceId='" + taskSpaceId + '\'' +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", workMap=" + workMap +
                '}';
    }
}
