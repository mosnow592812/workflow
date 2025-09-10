package com.ttjie.effi.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工作内容对象 effi_work
 *
 * @author ttjie
 */
public class EffiWork extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 工作标题 */
    @Excel(name = "工作标题")
    private String title;
    /** 工种类型 */
    @Excel(name = "工种类型")
    private Long typeId;
    /** 工种名称 */
    private String jobTitle;
    /** 工种职责 */
    private String job;
    /** 工作人员 */
    @Excel(name = "工作人员")
    private Long deviceId;
    /** 设备名称 */
    private String deviceName;
    /** 工作场地 */
    @Excel(name = "工作场地")
    private Long spaceId;
    /** 围栏名称 */
    private String fenceName;
    /** 数据 */
    private String fenceJson;
    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;
    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;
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
    public void setTypeId(Long typeId)
    {
        this.typeId = typeId;
    }

    public Long getTypeId()
    {
        return typeId;
    }
    /** 工种名称 */
    public String getJobTitle() {
        return jobTitle;
    }
    /** 工种职责 */
    public String getJob() {
        return job;
    }
    public void setDeviceId(Long deviceId)
    {
        this.deviceId = deviceId;
    }

    public Long getDeviceId()
    {
        return deviceId;
    }
    /** 设备名称 */
    public String getDeviceName() {
        return deviceName;
    }
    public void setSpaceId(Long spaceId)
    {
        this.spaceId = spaceId;
    }

    public Long getSpaceId()
    {
        return spaceId;
    }
    /** 围栏名称 */
    public String getFenceName() {
        return fenceName;
    }
    /** 数据 */
    public String getFenceJson() {
        return fenceJson;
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

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("title", getTitle())
            .append("typeId", getTypeId())
            .append("deviceId", getDeviceId())
            .append("spaceId", getSpaceId())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("remark", getRemark())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
