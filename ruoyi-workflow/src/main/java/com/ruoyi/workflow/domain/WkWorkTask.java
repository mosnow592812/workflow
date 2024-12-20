package com.ruoyi.workflow.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 工作任务对象 wk_work_task
 *
 * @author ruoyi
 */
public class WkWorkTask extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 任务标题 */
    @Excel(name = "任务标题")
    private Long title;
    /** 任务ID */
    @Excel(name = "任务ID")
    private Long workId;
    /** 工作标题 */
    private String workTitle;
    /** 员工ID */
    @Excel(name = "员工ID")
    private Long userId;
    /** 用户昵称 */
    private String nickName;
    /** 评分 */
    @Excel(name = "评分")
    private String score;
    /** 任务状态（1=未开始,2=工作中,3=已完成,4=未完成） */
    @Excel(name = "任务状态", readConverterExp = "1==未开始,2=工作中,3=已完成,4=未完成")
    private String state;
    /** 删除标志（0=代表存在,2=代表删除） */
    private String delFlag;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setTitle(Long title)
    {
        this.title = title;
    }

    public Long getTitle()
    {
        return title;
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
    public String getWorkTitle() {
        return workTitle;
    }
    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public Long getUserId()
    {
        return userId;
    }
    /** 用户昵称 */
    public String getNickName() {
        return nickName;
    }
    public void setScore(String score)
    {
        this.score = score;
    }

    public String getScore()
    {
        return score;
    }
    public void setState(String state)
    {
        this.state = state;
    }

    public String getState()
    {
        return state;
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
            .append("workId", getWorkId())
            .append("userId", getUserId())
            .append("score", getScore())
            .append("state", getState())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
