package com.ttjie.effi.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 告警信息对象 effi_tq_alarm
 *
 * @author ttjie
 */
public class EffiTqAlarm extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 序号 */
    private Long id;
    @Excel(name = "途强ID")
    private String tqId;
    /** 设备号 */
    @Excel(name = "设备号")
    private String imei;
    /** 设备名称 */
    @Excel(name = "设备名称")
    private String deviceName;
    /** 告警地址 */
    @Excel(name = "告警地址")
    private String alarmAddr;
    /** 告警消息 */
    @Excel(name = "告警消息")
    private String alarmMsg;
    /** 告警类型 */
    @Excel(name = "告警类型")
    private String alarmType;
    /** 经度 */
    @Excel(name = "经度")
    private String latitude;
    /** 纬度 */
    @Excel(name = "纬度")
    private String longitude;
    /** 设备标识 */
    @Excel(name = "设备标识")
    private String deviceSpecies;
    /** 读取状态 */
    @Excel(name = "读取状态")
    private String readStatus;
    /** 告警时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "告警时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date alarmTime;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }

    public String getTqId() { return tqId; }

    public void setTqId(String tqId) { this.tqId = tqId;  }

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
    public void setAlarmAddr(String alarmAddr)
    {
        this.alarmAddr = alarmAddr;
    }

    public String getAlarmAddr()
    {
        return alarmAddr;
    }
    public void setAlarmMsg(String alarmMsg)
    {
        this.alarmMsg = alarmMsg;
    }

    public String getAlarmMsg()
    {
        return alarmMsg;
    }
    public void setAlarmType(String alarmType)
    {
        this.alarmType = alarmType;
    }

    public String getAlarmType()
    {
        return alarmType;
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
    public void setDeviceSpecies(String deviceSpecies)
    {
        this.deviceSpecies = deviceSpecies;
    }

    public String getDeviceSpecies()
    {
        return deviceSpecies;
    }
    public void setReadStatus(String readStatus)
    {
        this.readStatus = readStatus;
    }

    public String getReadStatus()
    {
        return readStatus;
    }
    public void setAlarmTime(Date alarmTime)
    {
        this.alarmTime = alarmTime;
    }

    public Date getAlarmTime()
    {
        return alarmTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("tqId", getTqId())
            .append("imei", getImei())
            .append("deviceName", getDeviceName())
            .append("alarmAddr", getAlarmAddr())
            .append("alarmMsg", getAlarmMsg())
            .append("alarmType", getAlarmType())
            .append("latitude", getLatitude())
            .append("longitude", getLongitude())
            .append("deviceSpecies", getDeviceSpecies())
            .append("readStatus", getReadStatus())
            .append("alarmTime", getAlarmTime())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
