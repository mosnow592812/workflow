package com.ttjie.effi.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工作角度对象 effi_count_work
 *
 * @author ttjie
 */
public class EffiCountWork extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 员工ID */
    @Excel(name = "员工ID")
    private Long userId;
    /** 员工 */
    @Excel(name = "员工")
    private String userName;
    /** 工作ID */
    @Excel(name = "工作ID")
    private Long workId;
    /** 工作 */
    @Excel(name = "工作")
    private String workName;
    /** 工作面积 */
    @Excel(name = "工作面积")
    private BigDecimal workArea;
    /** 目标时效（单位：分钟） */
    @Excel(name = "目标时效", readConverterExp = "单=位：分钟")
    private Long targetAging;
    /** 实际时效（单位：分钟） */
    @Excel(name = "实际时效", readConverterExp = "单=位：分钟")
    private Long actualAging;
    /** 负责面积 */
    @Excel(name = "负责面积")
    private BigDecimal responsibleArea;
    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;
    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;
    /** 停留次数 */
    @Excel(name = "停留次数")
    private Long stayCount;
    /** 警告次数 */
    @Excel(name = "警告次数")
    private Long warningCount;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public Long getUserId()
    {
        return userId;
    }
    public void setUserName(String userName)
    {
        this.userName = userName;
    }

    public String getUserName()
    {
        return userName;
    }
    public void setWorkId(Long workId)
    {
        this.workId = workId;
    }

    public Long getWorkId()
    {
        return workId;
    }
    public void setWorkName(String workName)
    {
        this.workName = workName;
    }

    public String getWorkName()
    {
        return workName;
    }
    public void setWorkArea(BigDecimal workArea)
    {
        this.workArea = workArea;
    }

    public BigDecimal getWorkArea()
    {
        return workArea;
    }
    public void setTargetAging(Long targetAging)
    {
        this.targetAging = targetAging;
    }

    public Long getTargetAging()
    {
        return targetAging;
    }
    public void setActualAging(Long actualAging)
    {
        this.actualAging = actualAging;
    }

    public Long getActualAging()
    {
        return actualAging;
    }
    public void setResponsibleArea(BigDecimal responsibleArea)
    {
        this.responsibleArea = responsibleArea;
    }

    public BigDecimal getResponsibleArea()
    {
        return responsibleArea;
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
    public void setStayCount(Long stayCount)
    {
        this.stayCount = stayCount;
    }

    public Long getStayCount()
    {
        return stayCount;
    }
    public void setWarningCount(Long warningCount)
    {
        this.warningCount = warningCount;
    }

    public Long getWarningCount()
    {
        return warningCount;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("userId", getUserId())
            .append("userName", getUserName())
            .append("workId", getWorkId())
            .append("workName", getWorkName())
            .append("workArea", getWorkArea())
            .append("targetAging", getTargetAging())
            .append("actualAging", getActualAging())
            .append("responsibleArea", getResponsibleArea())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("stayCount", getStayCount())
            .append("warningCount", getWarningCount())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
