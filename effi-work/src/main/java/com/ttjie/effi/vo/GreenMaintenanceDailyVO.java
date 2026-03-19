package com.ttjie.effi.vo;

/**
 * 绿地养护日志日历每日明细 VO
 */
public class GreenMaintenanceDailyVO {

    /** 工作日期（yyyy-MM-dd） */
    private String workDate;
    /** 工种ID */
    private String typeId;
    /** 工种名称 */
    private String jobTitle;
    /** 工人姓名（顿号分隔） */
    private String deviceNames;

    public String getWorkDate() { return workDate; }
    public void setWorkDate(String workDate) { this.workDate = workDate; }

    public String getTypeId() { return typeId; }
    public void setTypeId(String typeId) { this.typeId = typeId; }

    public String getJobTitle() { return jobTitle; }
    public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }

    public String getDeviceNames() { return deviceNames; }
    public void setDeviceNames(String deviceNames) { this.deviceNames = deviceNames; }
}
