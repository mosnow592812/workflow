package com.ruoyi.workflow.domain;

import java.util.List;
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
    /** 工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类） */
    @Excel(name = "工作类型", readConverterExp = "1==大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类")
    private String type;
    /** 周期（1=一次性,2=工作日,3=自定义） */
    @Excel(name = "周期", readConverterExp = "1==一次性,2=工作日,3=自定义")
    private String term;
    /** 开始时间（如8:00～9:00） */
    @Excel(name = "开始时间", readConverterExp = "如=8:00～9:00")
    private String time;
    /** 结束时间（如8:00～9:00） */
    @Excel(name = "结束时间", readConverterExp = "如=8:00～9:00")
    private String endTime;
    /** 有效时间（有效时间区间） */
    @Excel(name = "有效时间", readConverterExp = "有=效时间区间")
    private String timeRange;
    /** 用户列表 */
    @Excel(name = "用户列表")
    private String userIds;
    /** 用户昵称 */
    private String nickName;
    /** 删除标志（0=代表存在,2=代表删除） */
    private String delFlag;
    /** 工作指标信息 */
    private List<WkWorkNorm> wkWorkNormList;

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
    public void setType(String type)
    {
        this.type = type;
    }

    public String getType()
    {
        return type;
    }
    public void setTerm(String term)
    {
        this.term = term;
    }

    public String getTerm()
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
    public void setEndTime(String endTime)
    {
        this.endTime = endTime;
    }

    public String getEndTime()
    {
        return endTime;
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
    public void setDelFlag(String delFlag)
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag()
    {
        return delFlag;
    }

    public List<WkWorkNorm> getWkWorkNormList()
    {
        return wkWorkNormList;
    }

    public void setWkWorkNormList(List<WkWorkNorm> wkWorkNormList)
    {
        this.wkWorkNormList = wkWorkNormList;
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
            .append("endTime", getEndTime())
            .append("timeRange", getTimeRange())
            .append("userIds", getUserIds())
            .append("remark", getRemark())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("wkWorkNormList", getWkWorkNormList())
            .toString();
    }
}
