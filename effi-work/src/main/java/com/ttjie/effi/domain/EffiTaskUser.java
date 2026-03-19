package com.ttjie.effi.domain;

import java.util.Date;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 任务绑定员工对象 effi_task_user
 *
 * @author ttjie
 */
public class EffiTaskUser extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    @Excel(name = "工作ID")
    private String jobId;
    private Long userId;
    private Integer status;
    /** 员工开始工作时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;
    /** 员工结束时间（预留） */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;
    private String nickName;
    private String jobName;
    private Long taskId;
    /** 任务开始日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date taskStartTime;
    /** 任务结束日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date taskEndTime;
    /** 工作区域名称 */
    private String spaceName;
    private List<EffiTaskUserUpload> effiTaskUserUploadList;

    public String getJobId() {
        return jobId;
    }

    public void setJobId(String jobId) {
        this.jobId = jobId;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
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

    public String getNickName() {
        return nickName;
    }

    public void setNickName(String nickName) {
        this.nickName = nickName;
    }

    public String getJobName() {
        return jobName;
    }

    public void setJobName(String jobName) {
        this.jobName = jobName;
    }

    public Long getTaskId() {
        return taskId;
    }

    public void setTaskId(Long taskId) {
        this.taskId = taskId;
    }

    public List<EffiTaskUserUpload> getEffiTaskUserUploadList() {
        return effiTaskUserUploadList;
    }

    public void setEffiTaskUserUploadList(List<EffiTaskUserUpload> effiTaskUserUploadList) {
        this.effiTaskUserUploadList = effiTaskUserUploadList;
    }

    public Date getTaskStartTime() {
        return taskStartTime;
    }

    public void setTaskStartTime(Date taskStartTime) {
        this.taskStartTime = taskStartTime;
    }

    public Date getTaskEndTime() {
        return taskEndTime;
    }

    public void setTaskEndTime(Date taskEndTime) {
        this.taskEndTime = taskEndTime;
    }

    public String getSpaceName() {
        return spaceName;
    }

    public void setSpaceName(String spaceName) {
        this.spaceName = spaceName;
    }

    @Override
    public String toString() {
        return "EffiTaskUser{" +
                "jobId='" + jobId + '\'' +
                ", userId=" + userId +
                ", status=" + status +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", nickName='" + nickName + '\'' +
                ", jobName='" + jobName + '\'' +
                ", taskId=" + taskId +
                ", effiTaskUserUploadList=" + effiTaskUserUploadList +
                '}';
    }
}
