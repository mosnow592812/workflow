package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.util.Date;

/**
 * 员工工作分析查询参数 DTO
 *
 * @author ttjie
 */
public class WorkAnalysisQueryDTO {

    /** 设备IMEI（可选，为空则查所有） */
    private String imei;

    /** 设备名称（模糊查询） */
    private String deviceName;

    /** 统计开始日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date startDate;

    /** 统计结束日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date endDate;

    /** 围栏名称（可选，用于按区域过滤） */
    private String fenceName;

    /** 任务ID（可选） */
    private String taskId;

    /** 使用的午休配置ID（为空则取默认配置） */
    private Long restConfigId;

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

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public String getFenceName() {
        return fenceName;
    }

    public void setFenceName(String fenceName) {
        this.fenceName = fenceName;
    }

    public String getTaskId() {
        return taskId;
    }

    public void setTaskId(String taskId) {
        this.taskId = taskId;
    }

    public Long getRestConfigId() {
        return restConfigId;
    }

    public void setRestConfigId(Long restConfigId) {
        this.restConfigId = restConfigId;
    }
}
