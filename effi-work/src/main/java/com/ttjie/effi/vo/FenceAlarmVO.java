package com.ttjie.effi.vo;

import java.util.Date;

/**
 * 围栏进出告警明细 VO（用于工作时长计算）
 */
public class FenceAlarmVO {

    /** 设备 IMEI */
    private String imei;

    /** 围栏名称 */
    private String fenceName;

    /** 告警时间 */
    private Date alarmTime;

    /** 告警消息 */
    private String alarmMsg;

    /** 是否进入围栏：1=进入，0=离开 */
    private Integer isEnter;

    public String getImei() { return imei; }
    public void setImei(String imei) { this.imei = imei; }

    public String getFenceName() { return fenceName; }
    public void setFenceName(String fenceName) { this.fenceName = fenceName; }

    public Date getAlarmTime() { return alarmTime; }
    public void setAlarmTime(Date alarmTime) { this.alarmTime = alarmTime; }

    public String getAlarmMsg() { return alarmMsg; }
    public void setAlarmMsg(String alarmMsg) { this.alarmMsg = alarmMsg; }

    public Integer getIsEnter() { return isEnter; }
    public void setIsEnter(Integer isEnter) { this.isEnter = isEnter; }
}
