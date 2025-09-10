package com.ttjie.effi.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 用户列表对象 effi_tq_devices
 *
 * @author ttjie
 */
public class EffiTqDevices extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 序号 */
    private Long id;
    /** IMEI */
    @Excel(name = "IMEI")
    private String imei;
    /** 设备名称 */
    @Excel(name = "设备名称")
    private String deviceName;
    /** 图强用户ID */
    @Excel(name = "图强用户ID")
    private String userId;
    /** 导入时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "导入时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date importTime;
    /** 到期时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "到期时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date expirationTime;
    /** 激活时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "激活时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date activationTime;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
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
    public void setUserId(String userId)
    {
        this.userId = userId;
    }

    public String getUserId()
    {
        return userId;
    }
    public void setImportTime(Date importTime)
    {
        this.importTime = importTime;
    }

    public Date getImportTime()
    {
        return importTime;
    }
    public void setExpirationTime(Date expirationTime)
    {
        this.expirationTime = expirationTime;
    }

    public Date getExpirationTime()
    {
        return expirationTime;
    }
    public void setActivationTime(Date activationTime)
    {
        this.activationTime = activationTime;
    }

    public Date getActivationTime()
    {
        return activationTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("imei", getImei())
            .append("deviceName", getDeviceName())
            .append("userId", getUserId())
            .append("importTime", getImportTime())
            .append("expirationTime", getExpirationTime())
            .append("createTime", getCreateTime())
            .append("activationTime", getActivationTime())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
