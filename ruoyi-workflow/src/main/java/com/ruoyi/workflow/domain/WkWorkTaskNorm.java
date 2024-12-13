package com.ruoyi.workflow.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 任务指标结果对象 wk_work_task_norm
 *
 * @author ruoyi
 */
public class WkWorkTaskNorm extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 任务ID */
    @Excel(name = "任务ID")
    private Long workTaskId;
    /** 指标类型 */
    @Excel(name = "指标类型")
    private Long type;
    /** 指标对象 */
    @Excel(name = "指标对象")
    private Long typeObj;
    /** 指标结果 */
    @Excel(name = "指标结果")
    private String typeValue;
    /** 帐号状态 */
    @Excel(name = "帐号状态")
    private String status;
    /** 删除标志 */
    private String delFlag;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setWorkTaskId(Long workTaskId)
    {
        this.workTaskId = workTaskId;
    }

    public Long getWorkTaskId()
    {
        return workTaskId;
    }
    public void setType(Long type)
    {
        this.type = type;
    }

    public Long getType()
    {
        return type;
    }
    public void setTypeObj(Long typeObj)
    {
        this.typeObj = typeObj;
    }

    public Long getTypeObj()
    {
        return typeObj;
    }
    public void setTypeValue(String typeValue)
    {
        this.typeValue = typeValue;
    }

    public String getTypeValue()
    {
        return typeValue;
    }
    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getStatus()
    {
        return status;
    }
    public void setDelFlag(String delFlag)
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag()
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("workTaskId", getWorkTaskId())
            .append("type", getType())
            .append("typeObj", getTypeObj())
            .append("typeValue", getTypeValue())
            .append("status", getStatus())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
