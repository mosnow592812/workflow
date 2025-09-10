package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工作场地对象 effi_space
 *
 * @author ttjie
 */
public class EffiSpace extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 场地名称 */
    @Excel(name = "场地名称")
    private String title;
    /** 围栏ID */
    @Excel(name = "围栏ID")
    private Long fenceId;
    /** 围栏名称 */
    private String fenceName;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setTitle(String title)
    {
        this.title = title;
    }

    public String getTitle()
    {
        return title;
    }
    public void setFenceId(Long fenceId)
    {
        this.fenceId = fenceId;
    }

    public Long getFenceId()
    {
        return fenceId;
    }
    /** 围栏名称 */
    public String getFenceName() {
        return fenceName;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("title", getTitle())
            .append("fenceId", getFenceId())
            .append("remark", getRemark())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
