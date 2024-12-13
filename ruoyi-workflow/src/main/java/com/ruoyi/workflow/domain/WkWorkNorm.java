package com.ruoyi.workflow.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 工作指标对象 wk_work_norm
 *
 * @author ruoyi
 */
public class WkWorkNorm extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 工作ID */
    @Excel(name = "工作ID")
    private Long workId;
    /** 工作标题 */
    private String title;
    /** 指标类型 */
    @Excel(name = "指标类型")
    private Long type;
    /** 指标对象 */
    @Excel(name = "指标对象")
    private String typeObj;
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
    public void setWorkId(Long workId)
    {
        this.workId = workId;
    }

    public Long getWorkId()
    {
        return workId;
    }
    /** 工作标题 */
    public String getTitle() {
        return title;
    }
    public void setType(Long type)
    {
        this.type = type;
    }

    public Long getType()
    {
        return type;
    }
    public void setTypeObj(String typeObj)
    {
        this.typeObj = typeObj;
    }

    public String getTypeObj()
    {
        return typeObj;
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
            .append("workId", getWorkId())
            .append("type", getType())
            .append("typeObj", getTypeObj())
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
