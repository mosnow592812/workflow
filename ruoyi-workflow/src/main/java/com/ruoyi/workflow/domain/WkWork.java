package com.ruoyi.workflow.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 工作内容对象 wk_work
 *
 * @author ruoyi
 */
public class WkWork extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 工作标题 */
    @Excel(name = "工作标题")
    private String title;
    /** 工作内容详细 */
    @Excel(name = "工作内容详细")
    private String descContent;
    /** 工作类型 */
    @Excel(name = "工作类型")
    private Long type;
    /** 周期 */
    @Excel(name = "周期")
    private Long term;
    /** 工作时间 */
    @Excel(name = "工作时间")
    private String time;
    /** 时间范围 */
    @Excel(name = "时间范围")
    private String timeRange;
    /** 用户列表 */
    @Excel(name = "用户列表")
    private String userIds;
    /** 用户昵称 */
    private String nickName;
    /** 指标列表 */
    @Excel(name = "指标列表")
    private String normIds;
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
    public void setTitle(String title)
    {
        this.title = title;
    }

    public String getTitle()
    {
        return title;
    }
    public void setDescContent(String descContent)
    {
        this.descContent = descContent;
    }

    public String getDescContent()
    {
        return descContent;
    }
    public void setType(Long type)
    {
        this.type = type;
    }

    public Long getType()
    {
        return type;
    }
    public void setTerm(Long term)
    {
        this.term = term;
    }

    public Long getTerm()
    {
        return term;
    }
    public void setTime(String time)
    {
        this.time = time;
    }

    public String getTime()
    {
        return time;
    }
    public void setTimeRange(String timeRange)
    {
        this.timeRange = timeRange;
    }

    public String getTimeRange()
    {
        return timeRange;
    }
    public void setUserIds(String userIds)
    {
        this.userIds = userIds;
    }

    public String getUserIds()
    {
        return userIds;
    }
    /** 用户昵称 */
    public String getNickName() {
        return nickName;
    }
    public void setNormIds(String normIds)
    {
        this.normIds = normIds;
    }

    public String getNormIds()
    {
        return normIds;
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
            .append("title", getTitle())
            .append("descContent", getDescContent())
            .append("type", getType())
            .append("term", getTerm())
            .append("time", getTime())
            .append("timeRange", getTimeRange())
            .append("userIds", getUserIds())
            .append("normIds", getNormIds())
            .append("remark", getRemark())
            .append("status", getStatus())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
