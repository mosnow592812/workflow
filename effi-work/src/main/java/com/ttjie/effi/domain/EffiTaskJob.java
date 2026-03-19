package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 任务绑定工作对象 effi_task_job
 *
 * @author ttjie
 */
public class EffiTaskJob extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;
    /** 绑定任务ID */
    @Excel(name = "绑定任务ID")
    private String taskId;
    /** 工作id */
    @Excel(name = "工作id")
    private String jobId;

    @Excel(name = "工作名称")
    private String jobName;

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setTaskId(String taskId)
    {
        this.taskId = taskId;
    }

    public String getTaskId()
    {
        return taskId;
    }
    public void setJobId(String jobId)
    {
        this.jobId = jobId;
    }

    public String getJobId()
    {
        return jobId;
    }

    public String getJobName() { return jobName; }

    public void setJobName(String jobName) { this.jobName = jobName; }

    public EffiTaskJob() {
    }

    public EffiTaskJob(String taskId, String jobId, String jobName) {
        this.taskId = taskId;
        this.jobId = jobId;
        this.jobName = jobName;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("taskId", getTaskId())
            .append("jobId", getJobId())
                .append("jobName", getJobName())
            .toString();
    }
}
