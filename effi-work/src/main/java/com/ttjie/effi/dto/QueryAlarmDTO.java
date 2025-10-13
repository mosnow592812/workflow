package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.util.Date;
import java.util.List;

public class QueryAlarmDTO extends QueryDTO{

    protected Long id;
    protected String tqId;
    protected String imei;
    protected String deviceName;
    protected String alarmAddr;
    protected String alarmMsg;
    protected String alarmType;
    protected String latitude;
    protected String longitude;
    protected String deviceSpecies;
    protected String readStatus;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    protected Date alarmTime;
    protected List<String> imeis;
    protected List<String> alarmTypes;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTqId() {
        return tqId;
    }

    public void setTqId(String tqId) {
        this.tqId = tqId;
    }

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

    public String getAlarmAddr() {
        return alarmAddr;
    }

    public void setAlarmAddr(String alarmAddr) {
        this.alarmAddr = alarmAddr;
    }

    public String getAlarmMsg() {
        return alarmMsg;
    }

    public void setAlarmMsg(String alarmMsg) {
        this.alarmMsg = alarmMsg;
    }

    public String getAlarmType() {
        return alarmType;
    }

    public void setAlarmType(String alarmType) {
        this.alarmType = alarmType;
    }

    public String getLatitude() {
        return latitude;
    }

    public void setLatitude(String latitude) {
        this.latitude = latitude;
    }

    public String getLongitude() {
        return longitude;
    }

    public void setLongitude(String longitude) {
        this.longitude = longitude;
    }

    public String getDeviceSpecies() {
        return deviceSpecies;
    }

    public void setDeviceSpecies(String deviceSpecies) {
        this.deviceSpecies = deviceSpecies;
    }

    public String getReadStatus() {
        return readStatus;
    }

    public void setReadStatus(String readStatus) {
        this.readStatus = readStatus;
    }

    public Date getAlarmTime() {
        return alarmTime;
    }

    public void setAlarmTime(Date alarmTime) {
        this.alarmTime = alarmTime;
    }

    public List<String> getImeis() {
        return imeis;
    }

    public void setImeis(List<String> imeis) {
        this.imeis = imeis;
    }

    public List<String> getAlarmTypes() {
        return alarmTypes;
    }

    public void setAlarmTypes(List<String> alarmTypes) {
        this.alarmTypes = alarmTypes;
    }
}
