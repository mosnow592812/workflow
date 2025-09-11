package com.ttjie.effi.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工牌轨迹数据对象 effi_tra_data
 *
 * @author ttjie
 */
public class EffiTraData extends BaseEntity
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
    /** 定位时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "定位时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date gpsTime;
    /** 网关时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "网关时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date gateTime;
    /** 平均速度 */
    @Excel(name = "平均速度")
    private Long speed;
    /** 方向(0°- 360°北-&gt;东-&gt;南-&gt;西-&gt;北) */
    @Excel(name = "方向(0°- 360°北-&gt;东-&gt;南-&gt;西-&gt;北)")
    private Long direction;
    /** 经度 */
    @Excel(name = "经度")
    private String longitude;
    /** 纬度 */
    @Excel(name = "纬度")
    private String latitude;
    /** 定位模式(0-卫星；1-WiFi；2-基站；) */
    @Excel(name = "定位模式(0-卫星；1-WiFi；2-基站；)")
    private String locType;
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
    public void setGpsTime(Date gpsTime)
    {
        this.gpsTime = gpsTime;
    }

    public Date getGpsTime()
    {
        return gpsTime;
    }
    public void setGateTime(Date gateTime)
    {
        this.gateTime = gateTime;
    }

    public Date getGateTime()
    {
        return gateTime;
    }
    public void setSpeed(Long speed)
    {
        this.speed = speed;
    }

    public Long getSpeed()
    {
        return speed;
    }
    public void setDirection(Long direction)
    {
        this.direction = direction;
    }

    public Long getDirection()
    {
        return direction;
    }
    public void setLongitude(String longitude)
    {
        this.longitude = longitude;
    }

    public String getLongitude()
    {
        return longitude;
    }
    public void setLatitude(String latitude)
    {
        this.latitude = latitude;
    }

    public String getLatitude()
    {
        return latitude;
    }
    public void setLocType(String locType)
    {
        this.locType = locType;
    }

    public String getLocType()
    {
        return locType;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("tqId", getTqId())
            .append("imei", getImei())
            .append("deviceName", getDeviceName())
            .append("createTime", getCreateTime())
            .append("gpsTime", getGpsTime())
            .append("gateTime", getGateTime())
            .append("speed", getSpeed())
            .append("direction", getDirection())
            .append("longitude", getLongitude())
            .append("latitude", getLatitude())
            .append("locType", getLocType())
            .toString();
    }
}
