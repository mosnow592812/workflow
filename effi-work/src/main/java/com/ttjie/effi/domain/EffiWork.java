package com.ttjie.effi.domain;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工作内容（员工/工种/围栏）对象 effi_work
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
    /** 工种时效*/
    private BigDecimal effic;
    /** 工作人员 */
    @Excel(name = "工作人员")
    private String deviceId;
    /** 设备名称 */
    private String deviceName;
    /** 工作场地 */
    @Excel(name = "工作场地")
    private String spaceId;
    /** 围栏名称 */
    private String fenceName;
    /** 数据 */
    private String fenceJson;
    /** 围栏面积 */
    private double fenceArea;
    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;
    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;
    @Excel(name = "完成状态", readConverterExp = "0=未完成,1=已完成")
    private String status;
    /** 预计时间 */
    private BigDecimal projectedTime;

    private List<EffiTqDevices> deviceList;

    private List<EffiSpace> spaceList;

    public List<EffiSpace> getSpaceList() {
        return spaceList;
    }

    public void setSpaceList(List<EffiSpace> spaceList) {
        this.spaceList = spaceList;
    }

    public List<EffiTqDevices> getDeviceList() { return deviceList;  }

    public String getStatus() { return status;  }

    public void setStatus(String status) { this.status = status; }

    public void setDeviceList(List<EffiTqDevices> deviceList) {
        this.deviceList = deviceList;
    }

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

    public BigDecimal getProjectedTime() {
        return projectedTime;
    }

    public void setProjectedTime(BigDecimal projectedTime) {
        this.projectedTime = projectedTime;
    }

    public BigDecimal getEffic() {
        return effic;
    }

    public void setEffic(BigDecimal effic) {
        this.effic = effic;
    }

    public void setDeviceId(String deviceId)
    {
        this.deviceId = deviceId;
    }

    public String getDeviceId()
    {
        return deviceId;
    }
    /** 设备名称 */
    public String getDeviceName() {
        return deviceName;
    }
    public void setSpaceId(String spaceId)
    {
        this.spaceId = spaceId;
    }

    public String getSpaceId()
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
    /** 面积 */
    public double getFenceArea() {
        return fenceArea;
    }

    public void setFenceArea(double fenceArea) {
        this.fenceArea = fenceArea;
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
