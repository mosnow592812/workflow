package com.ttjie.effi.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工牌行程数据对象 effi_tra_trip
 *
 * @author ttjie
 */
public class EffiTraTrip extends BaseEntity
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
    /** 行程开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "行程开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;
    /** 行程结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "行程结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;
    /** 开始地址 */
    @Excel(name = "开始地址")
    private String startAddr;
    /** 结束地址 */
    @Excel(name = "结束地址")
    private String endAddr;
    /** 起始纬度 */
    @Excel(name = "起始纬度")
    private String startLatitude;
    /** 起始经度 */
    @Excel(name = "起始经度")
    private String startLongitude;
    /** 结束纬度 */
    @Excel(name = "结束纬度")
    private String endLatitude;
    /** 结束经度 */
    @Excel(name = "结束经度")
    private String endLongitude;
    /** 最高速度 */
    @Excel(name = "最高速度")
    private BigDecimal highestSpeed;
    /** 平均速度 */
    @Excel(name = "平均速度")
    private BigDecimal averageSpeed;
    /** 总行程(公里) */
    @Excel(name = "总行程(公里)")
    private BigDecimal mileage;
    /** 总时间(s) */
    @Excel(name = "总时间(s)")
    private Long totalTime;
    /** 待定 */
    @Excel(name = "待定")
    private String totalLocNum;
    /** 分段类型 */
    @Excel(name = "分段类型")
    private String type;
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
    public void setStartAddr(String startAddr)
    {
        this.startAddr = startAddr;
    }

    public String getStartAddr()
    {
        return startAddr;
    }
    public void setEndAddr(String endAddr)
    {
        this.endAddr = endAddr;
    }

    public String getEndAddr()
    {
        return endAddr;
    }
    public void setStartLatitude(String startLatitude)
    {
        this.startLatitude = startLatitude;
    }

    public String getStartLatitude()
    {
        return startLatitude;
    }
    public void setStartLongitude(String startLongitude)
    {
        this.startLongitude = startLongitude;
    }

    public String getStartLongitude()
    {
        return startLongitude;
    }
    public void setEndLatitude(String endLatitude)
    {
        this.endLatitude = endLatitude;
    }

    public String getEndLatitude()
    {
        return endLatitude;
    }
    public void setEndLongitude(String endLongitude)
    {
        this.endLongitude = endLongitude;
    }

    public String getEndLongitude()
    {
        return endLongitude;
    }
    public void setHighestSpeed(BigDecimal highestSpeed)
    {
        this.highestSpeed = highestSpeed;
    }

    public BigDecimal getHighestSpeed()
    {
        return highestSpeed;
    }
    public void setAverageSpeed(BigDecimal averageSpeed)
    {
        this.averageSpeed = averageSpeed;
    }

    public BigDecimal getAverageSpeed()
    {
        return averageSpeed;
    }
    public void setMileage(BigDecimal mileage)
    {
        this.mileage = mileage;
    }

    public BigDecimal getMileage()
    {
        return mileage;
    }
    public void setTotalTime(Long totalTime)
    {
        this.totalTime = totalTime;
    }

    public Long getTotalTime()
    {
        return totalTime;
    }
    public void setTotalLocNum(String totalLocNum)
    {
        this.totalLocNum = totalLocNum;
    }

    public String getTotalLocNum()
    {
        return totalLocNum;
    }
    public void setType(String type)
    {
        this.type = type;
    }

    public String getType()
    {
        return type;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("tqId", getTqId())
            .append("imei", getImei())
            .append("deviceName", getDeviceName())
            .append("createTime", getCreateTime())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("startAddr", getStartAddr())
            .append("endAddr", getEndAddr())
            .append("startLatitude", getStartLatitude())
            .append("startLongitude", getStartLongitude())
            .append("endLatitude", getEndLatitude())
            .append("endLongitude", getEndLongitude())
            .append("highestSpeed", getHighestSpeed())
            .append("averageSpeed", getAverageSpeed())
            .append("mileage", getMileage())
            .append("totalTime", getTotalTime())
            .append("totalLocNum", getTotalLocNum())
            .append("type", getType())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
