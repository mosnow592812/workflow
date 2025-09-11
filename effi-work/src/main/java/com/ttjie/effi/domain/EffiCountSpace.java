package com.ttjie.effi.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 场地角度对象 effi_count_space
 *
 * @author ttjie
 */
public class EffiCountSpace extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 工作ID */
    @Excel(name = "工作ID")
    private Long workId;
    /** 用户ID */
    @Excel(name = "用户ID")
    private Long userId;
    /** 工种ID */
    @Excel(name = "工种ID")
    private Long typeId;
    /** 场地ID */
    @Excel(name = "场地ID")
    private Long spaceId;
    /** 工作面积 */
    @Excel(name = "工作面积")
    private Long spaceArea;
    /** 负责面积 */
    @Excel(name = "负责面积")
    private Long chargeArea;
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
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;
    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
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
    public void setWorkId(Long workId)
    {
        this.workId = workId;
    }

    public Long getWorkId()
    {
        return workId;
    }
    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public Long getUserId()
    {
        return userId;
    }
    public void setTypeId(Long typeId)
    {
        this.typeId = typeId;
    }

    public Long getTypeId()
    {
        return typeId;
    }
    public void setSpaceId(Long spaceId)
    {
        this.spaceId = spaceId;
    }

    public Long getSpaceId()
    {
        return spaceId;
    }
    public void setSpaceArea(Long spaceArea)
    {
        this.spaceArea = spaceArea;
    }

    public Long getSpaceArea()
    {
        return spaceArea;
    }
    public void setChargeArea(Long chargeArea)
    {
        this.chargeArea = chargeArea;
    }

    public Long getChargeArea()
    {
        return chargeArea;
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
            .append("workId", getWorkId())
            .append("userId", getUserId())
            .append("typeId", getTypeId())
            .append("spaceId", getSpaceId())
            .append("spaceArea", getSpaceArea())
            .append("chargeArea", getChargeArea())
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
