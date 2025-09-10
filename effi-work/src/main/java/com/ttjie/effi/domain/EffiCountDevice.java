package com.ttjie.effi.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 员工角度对象 effi_count_device
 *
 * @author ttjie
 */
public class EffiCountDevice extends BaseEntity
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
    /** 员工 */
    @Excel(name = "员工")
    private String workName;
    /** 工种ID */
    @Excel(name = "工种ID")
    private Long typeId;
    /** 工种 */
    @Excel(name = "工种")
    private String typeName;
    /** 围栏记录（停留记录，警告记录） */
    @Excel(name = "围栏记录", readConverterExp = "停=留记录，警告记录")
    private String alarmId;
    /** 目标时效 */
    @Excel(name = "目标时效")
    private BigDecimal targetDffi;
    /** 工作时效 */
    @Excel(name = "工作时效")
    private BigDecimal workEffi;
    /** 工作时间差 */
    @Excel(name = "工作时间差")
    private BigDecimal workDiff;
    /** 总行程（米） */
    @Excel(name = "总行程", readConverterExp = "米=")
    private BigDecimal sumRoute;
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
    public void setTypeId(Long typeId)
    {
        this.typeId = typeId;
    }

    public Long getTypeId()
    {
        return typeId;
    }
    public void setTypeName(String typeName)
    {
        this.typeName = typeName;
    }

    public String getTypeName()
    {
        return typeName;
    }
    public void setAlarmId(String alarmId)
    {
        this.alarmId = alarmId;
    }

    public String getAlarmId()
    {
        return alarmId;
    }
    public void setTargetDffi(BigDecimal targetDffi)
    {
        this.targetDffi = targetDffi;
    }

    public BigDecimal getTargetDffi()
    {
        return targetDffi;
    }
    public void setWorkEffi(BigDecimal workEffi)
    {
        this.workEffi = workEffi;
    }

    public BigDecimal getWorkEffi()
    {
        return workEffi;
    }
    public void setWorkDiff(BigDecimal workDiff)
    {
        this.workDiff = workDiff;
    }

    public BigDecimal getWorkDiff()
    {
        return workDiff;
    }
    public void setSumRoute(BigDecimal sumRoute)
    {
        this.sumRoute = sumRoute;
    }

    public BigDecimal getSumRoute()
    {
        return sumRoute;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("userId", getUserId())
            .append("userName", getUserName())
            .append("workId", getWorkId())
            .append("workName", getWorkName())
            .append("typeId", getTypeId())
            .append("typeName", getTypeName())
            .append("alarmId", getAlarmId())
            .append("targetDffi", getTargetDffi())
            .append("workEffi", getWorkEffi())
            .append("workDiff", getWorkDiff())
            .append("sumRoute", getSumRoute())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
