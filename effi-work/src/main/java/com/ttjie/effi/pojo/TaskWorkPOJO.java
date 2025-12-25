package com.ttjie.effi.pojo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.ttjie.common.annotation.Excel;
import com.ttjie.effi.dto.workMapDTO;

import java.util.Date;
import java.util.List;

public class TaskWorkPOJO {
    private String taskId;
    private String taskName;
    private String taskSpaceId;
    private String title;
    private Date startTime;
    private Date endTime;
    private int status;
    private Date createTime;
    private Date updateTime;
    private String createBy;
    private String updateBy;
    private int delFlag;
    private List<workMapDTO> workMapDTOList;


    //workMap = [{title:'松土',user:[{userId:1,nickName:'绿化'},{userId:1,nickName:'绿化'}]}]

    public List<workMapDTO> getWorkMapDTOList() {
        return workMapDTOList;
    }

    public void setWorkMapDTOList(List<workMapDTO> workMapDTOList) {
        this.workMapDTOList = workMapDTOList;
    }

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

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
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

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public String getCreateBy() {
        return createBy;
    }

    public void setCreateBy(String createBy) {
        this.createBy = createBy;
    }

    public String getUpdateBy() {
        return updateBy;
    }

    public void setUpdateBy(String updateBy) {
        this.updateBy = updateBy;
    }

    public int getDelFlag() {
        return delFlag;
    }

    public void setDelFlag(int delFlag) {
        this.delFlag = delFlag;
    }

    @Override
    public String toString() {
        return "TaskWorkPOJO{" +
                "taskId='" + taskId + '\'' +
                ", taskName='" + taskName + '\'' +
                ", taskSpaceId='" + taskSpaceId + '\'' +
                ", title='" + title + '\'' +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", createBy='" + createBy + '\'' +
                ", updateBy='" + updateBy + '\'' +
                ", delFlag=" + delFlag +
                '}';
    }
}
