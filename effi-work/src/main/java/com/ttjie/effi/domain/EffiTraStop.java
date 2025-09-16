package com.ttjie.effi.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工牌轨迹停留数据对象 effi_tra_stop
 *
 * @author ttjie
 */
public class EffiTraStop extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;
    /** 途强ID */
    @Excel(name = "途强ID")
    private String tqId;
    /** 途强设备码 */
    @Excel(name = "途强设备码")
    private String imei;
    /** 途强设备名称(自设置) */
    @Excel(name = "途强设备名称(自设置)")
    private String deviceName;
    /** 停留时间(s) */
    @Excel(name = "停留时间(s)")
    private Long stayTime;
    /** 停留地址 */
    @Excel(name = "停留地址")
    private String address;
    /** 经度 */
    @Excel(name = "经度")
    private String latitude;
    /** 纬度 */
    @Excel(name = "纬度")
    private String longitude;
    /** 停留开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "停留开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;
    /** 停留结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "停留结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;
    /** 停留类型 */
    @Excel(name = "停留类型")
    private String stopType;
    /** 停留模型 */
    @Excel(name = "停留模型")
    private String stopMode;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setTqId(String tqId)
    {
        this.tqId = tqId;
    }

    public String getTqId()
    {
        return tqId;
    }
    public void setImei(String imei)
    {
        this.imei = imei;
    }

    public String getImei()
    {
        return imei;
    }
    public void setDeviceName(String deviceName)
    {
        this.deviceName = deviceName;
    }

    public String getDeviceName()
    {
        return deviceName;
    }
    public void setStayTime(Long stayTime)
    {
        this.stayTime = stayTime;
    }

    public Long getStayTime()
    {
        return stayTime;
    }
    public void setAddress(String address)
    {
        this.address = address;
    }

    public String getAddress()
    {
        return address;
    }
    public void setLatitude(String latitude)
    {
        this.latitude = latitude;
    }

    public String getLatitude()
    {
        return latitude;
    }
    public void setLongitude(String longitude)
    {
        this.longitude = longitude;
    }

    public String getLongitude()
    {
        return longitude;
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
    public void setStopType(String stopType)
    {
        this.stopType = stopType;
    }

    public String getStopType()
    {
        return stopType;
    }
    public void setStopMode(String stopMode)
    {
        this.stopMode = stopMode;
    }

    public String getStopMode()
    {
        return stopMode;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("tqId", getTqId())
            .append("imei", getImei())
            .append("deviceName", getDeviceName())
            .append("stayTime", getStayTime())
            .append("address", getAddress())
            .append("latitude", getLatitude())
            .append("longitude", getLongitude())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("stopType", getStopType())
            .append("stopMode", getStopMode())
            .toString();
    }
}
