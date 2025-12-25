package com.ttjie.effi.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 保洁工作数据对象 effi_clean_work
 *
 * @author ttjie
 */
public class EffiCleanWork extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private String id;
    /** 工作日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "工作日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date cleanDate;
    /** 员工绑定设备ID */
    @Excel(name = "员工绑定设备ID")
    private String deviceId;
    /** IMEI */
    private String imei;
    /** 设备名称 */
    private String deviceName;
    /** 负责街道数量 */
    @Excel(name = "负责街道数量")
    private Integer bindStreetCount;
    /** 实际扫了多少街道 */
    @Excel(name = "实际扫了多少街道")
    private Integer cleanStreetCount;
    /** 最早分拣时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "最早分拣时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date firstSortingTime;
    /** 最晚分拣时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "最晚分拣时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date lastSortingTime;
    /** 停留警告次数 */
    @Excel(name = "停留警告次数")
    private Integer stopAlarmCount;
    public void setId(String id)
    {
        this.id = id;
    }

    public String getId()
    {
        return id;
    }
    public void setCleanDate(Date cleanDate)
    {
        this.cleanDate = cleanDate;
    }

    public Date getCleanDate()
    {
        return cleanDate;
    }
    public void setDeviceId(String deviceId)
    {
        this.deviceId = deviceId;
    }

    public String getDeviceId()
    {
        return deviceId;
    }
    /** IMEI */
    public String getImei() {
        return imei;
    }
    /** 设备名称 */
    public String getDeviceName() {
        return deviceName;
    }
    public void setBindStreetCount(Integer bindStreetCount)
    {
        this.bindStreetCount = bindStreetCount;
    }

    public Integer getBindStreetCount()
    {
        return bindStreetCount;
    }
    public void setCleanStreetCount(Integer cleanStreetCount)
    {
        this.cleanStreetCount = cleanStreetCount;
    }

    public Integer getCleanStreetCount()
    {
        return cleanStreetCount;
    }
    public void setFirstSortingTime(Date firstSortingTime)
    {
        this.firstSortingTime = firstSortingTime;
    }

    public Date getFirstSortingTime()
    {
        return firstSortingTime;
    }
    public void setLastSortingTime(Date lastSortingTime)
    {
        this.lastSortingTime = lastSortingTime;
    }

    public Date getLastSortingTime()
    {
        return lastSortingTime;
    }
    public void setStopAlarmCount(Integer stopAlarmCount)
    {
        this.stopAlarmCount = stopAlarmCount;
    }

    public Integer getStopAlarmCount()
    {
        return stopAlarmCount;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("cleanDate", getCleanDate())
            .append("deviceId", getDeviceId())
            .append("bindStreetCount", getBindStreetCount())
            .append("cleanStreetCount", getCleanStreetCount())
            .append("firstSortingTime", getFirstSortingTime())
            .append("lastSortingTime", getLastSortingTime())
            .append("stopAlarmCount", getStopAlarmCount())
            .toString();
    }
}
