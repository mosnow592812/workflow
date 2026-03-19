package com.ttjie.effi.vo;

import java.util.List;

/**
 * 员工工作分析结果 VO
 *
 * @author ttjie
 */
public class WorkAnalysisVO {

    /** 设备IMEI */
    private String imei;

    /** 员工姓名（设备名称） */
    private String deviceName;

    /** 当前工种名称 */
    private String jobTitle;

    /** 工作区域（围栏名称） */
    private String fenceName;

    /** 任务名称 */
    private String taskName;

    /** 进入围栏次数（进围栏告警数） */
    private Integer enterCount;

    /** 离开围栏次数（出围栏告警数） */
    private Integer exitCount;

    /** 在围栏内工作时长（秒），首次进入~最后离开，排除午休 */
    private Long workDuration;

    /** 工作时长格式化（HH:mm:ss） */
    private String workDurationStr;

    /** 首次进入围栏时间（用于展示） */
    private String fenceEnterTime;

    /** 最后离开围栏时间（用于展示） */
    private String fenceExitTime;

    /** 在围栏内停留总时长（秒），排除午休 */
    private Long stopDuration;

    /** 停留时长格式化（HH:mm:ss） */
    private String stopDurationStr;

    /** 统计日期 */
    private String statDate;

    /** 告警详情列表 */
    private List<AlarmDetailVO> alarmDetails;

    // --- Getters & Setters ---
    public String getImei() { return imei; }
    public void setImei(String imei) { this.imei = imei; }

    public String getDeviceName() { return deviceName; }
    public void setDeviceName(String deviceName) { this.deviceName = deviceName; }

    public String getJobTitle() { return jobTitle; }
    public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }

    public String getFenceName() { return fenceName; }
    public void setFenceName(String fenceName) { this.fenceName = fenceName; }

    public String getTaskName() { return taskName; }
    public void setTaskName(String taskName) { this.taskName = taskName; }

    public Integer getEnterCount() { return enterCount; }
    public void setEnterCount(Integer enterCount) { this.enterCount = enterCount; }

    public Integer getExitCount() { return exitCount; }
    public void setExitCount(Integer exitCount) { this.exitCount = exitCount; }

    public Long getWorkDuration() { return workDuration; }
    public void setWorkDuration(Long workDuration) {
        this.workDuration = workDuration;
        this.workDurationStr = formatSeconds(workDuration);
    }

    public Long getStopDuration() {
        return stopDuration;
    }

    public void setStopDuration(Long stopDuration) {
        this.stopDuration = stopDuration;
    }

    public String getStopDurationStr() {
        return stopDurationStr;
    }

    public void setStopDurationStr(String stopDurationStr) {
        this.stopDurationStr = stopDurationStr;
    }

    public String getWorkDurationStr() { return workDurationStr; }

    public String getFenceEnterTime() { return fenceEnterTime; }
    public void setFenceEnterTime(String fenceEnterTime) { this.fenceEnterTime = fenceEnterTime; }

    public String getFenceExitTime() { return fenceExitTime; }
    public void setFenceExitTime(String fenceExitTime) { this.fenceExitTime = fenceExitTime; }

    public String getStatDate() { return statDate; }
    public void setStatDate(String statDate) { this.statDate = statDate; }

    public List<AlarmDetailVO> getAlarmDetails() { return alarmDetails; }
    public void setAlarmDetails(List<AlarmDetailVO> alarmDetails) { this.alarmDetails = alarmDetails; }

    /** 秒数格式化为 HH:mm:ss */
    private String formatSeconds(Long seconds) {
        if (seconds == null || seconds < 0) return "00:00:00";
        long h = seconds / 3600;
        long m = (seconds % 3600) / 60;
        long s = seconds % 60;
        return String.format("%02d:%02d:%02d", h, m, s);
    }

    // ---- 内部 VO：告警详情 ----
    public static class AlarmDetailVO {
        /** 告警类型 */
        private String alarmType;
        /** 告警消息 */
        private String alarmMsg;
        /** 告警时间 */
        private String alarmTime;
        /** 是否入围栏 */
        private Boolean isEnter;

        public String getAlarmType() { return alarmType; }
        public void setAlarmType(String alarmType) { this.alarmType = alarmType; }
        public String getAlarmMsg() { return alarmMsg; }
        public void setAlarmMsg(String alarmMsg) { this.alarmMsg = alarmMsg; }
        public String getAlarmTime() { return alarmTime; }
        public void setAlarmTime(String alarmTime) { this.alarmTime = alarmTime; }
        public Boolean getIsEnter() { return isEnter; }
        public void setIsEnter(Boolean isEnter) { this.isEnter = isEnter; }
    }
}
