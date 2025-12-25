package com.ttjie.effi.domain;

import java.util.Date;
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

    /** 工作ID */
    @Excel(name = "工作ID")
    private String jobId;
    /** 绑定员工ID */
    @Excel(name = "绑定员工ID")
    private Long userId;
    /** 当前员工任务状态【0-未完成；1-已完成；2-返工】 */
    @Excel(name = "当前员工任务状态【0-未完成；1-已完成；2-返工】")
    private Integer status;
    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;
    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;
    public void setJobId(String jobId)
    {
        this.jobId = jobId;
    }

    public String getJobId()
    {
        return jobId;
    }
    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public Long getUserId()
    {
        return userId;
    }
    public void setStatus(Integer status)
    {
        this.status = status;
    }

    public Integer getStatus()
    {
        return status;
    }
    public void setStartTime(Date startTime)
    {
        this.startTime = startTime;
    }

    public Date getStartTime()
    {
        return startTime;
    }
    public void setEndTime(Date endTime)
    {
        this.endTime = endTime;
    }

    public Date getEndTime()
    {
        return endTime;
    }

    public EffiTaskUser(String jobId, Long userId, Date startTime, Date endTime) {
        this.jobId = jobId;
        this.userId = userId;
        this.startTime = startTime;
        this.endTime = endTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("jobId", getJobId())
            .append("userId", getUserId())
            .append("status", getStatus())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .toString();
    }
}
