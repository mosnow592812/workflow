package com.ttjie.effi.dto;

import lombok.Data;

import java.math.BigDecimal;

public class EffiCountWorkDeviceDTO {
    private String imei;// imei
    private String deviceName;// 设备昵称
    private BigDecimal targetEfficiency;// 目标时效
    private BigDecimal realEfficiency;// 实际时效
    private BigDecimal personalArea;// 负责面积
    private Long stopCount;// 停留次数
    private Long alarmCount;// 警告次数

    public String getImei() {
        return imei;
    }

    public void setImei(String imei) {
        this.imei = imei;
    }

    public String getDeviceName() {
        return deviceName;
    }

    public void setDeviceName(String deviceName) {
        this.deviceName = deviceName;
    }

    public BigDecimal getTargetEfficiency() {
        return targetEfficiency;
    }

    public void setTargetEfficiency(BigDecimal targetEfficiency) {
        this.targetEfficiency = targetEfficiency;
    }

    public BigDecimal getRealEfficiency() {
        return realEfficiency;
    }

    public void setRealEfficiency(BigDecimal realEfficiency) {
        this.realEfficiency = realEfficiency;
    }

    public BigDecimal getPersonalArea() {
        return personalArea;
    }

    public void setPersonalArea(BigDecimal personalArea) {
        this.personalArea = personalArea;
    }

    public Long getStopCount() {
        return stopCount;
    }

    public void setStopCount(Long stopCount) {
        this.stopCount = stopCount;
    }

    public Long getAlarmCount() {
        return alarmCount;
    }

    public void setAlarmCount(Long alarmCount) {
        this.alarmCount = alarmCount;
    }
}
