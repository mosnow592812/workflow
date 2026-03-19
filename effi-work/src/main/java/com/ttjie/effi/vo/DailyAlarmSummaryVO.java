package com.ttjie.effi.vo;

/**
 * 日常告警汇总 VO
 * 以「日期 + 员工」为维度，汇总各子任务的进出围栏告警次数和停留时长
 *
 * @author ttjie
 */
public class DailyAlarmSummaryVO {

    /** 统计日期 */
    private String statDate;

    /** 员工姓名 */
    private String nickName;

    /** 员工userId */
    private Long userId;

    /** 子任务工种名称 */
    private String jobName;

    /** 子任务ID */
    private String jobId;

    /** 任务名称 */
    private String taskName;

    /** 任务ID */
    private String taskId;

    /** 进入围栏次数 */
    private Integer enterCount;

    /** 离开围栏次数 */
    private Integer exitCount;

    /** 停留告警次数 */
    private Integer stayCount;

    /** 停留总时长（秒），已去除午休时间 */
    private Long stayDuration;

    /** 停留总时长格式化（HH:mm:ss） */
    private String stayDurationStr;

    public String getStatDate() { return statDate; }
    public void setStatDate(String statDate) { this.statDate = statDate; }

    public String getNickName() { return nickName; }
    public void setNickName(String nickName) { this.nickName = nickName; }

    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public String getJobName() { return jobName; }
    public void setJobName(String jobName) { this.jobName = jobName; }

    public String getJobId() { return jobId; }
    public void setJobId(String jobId) { this.jobId = jobId; }

    public String getTaskName() { return taskName; }
    public void setTaskName(String taskName) { this.taskName = taskName; }

    public String getTaskId() { return taskId; }
    public void setTaskId(String taskId) { this.taskId = taskId; }

    public Integer getEnterCount() { return enterCount; }
    public void setEnterCount(Integer enterCount) { this.enterCount = enterCount; }

    public Integer getExitCount() { return exitCount; }
    public void setExitCount(Integer exitCount) { this.exitCount = exitCount; }

    public Integer getStayCount() { return stayCount; }
    public void setStayCount(Integer stayCount) { this.stayCount = stayCount; }

    public Long getStayDuration() { return stayDuration; }
    public void setStayDuration(Long stayDuration) {
        this.stayDuration = stayDuration;
        this.stayDurationStr = formatSeconds(stayDuration);
    }

    public String getStayDurationStr() { return stayDurationStr; }

    private String formatSeconds(Long seconds) {
        if (seconds == null || seconds <= 0) return "00:00:00";
        long h = seconds / 3600;
        long m = (seconds % 3600) / 60;
        long s = seconds % 60;
        return String.format("%02d:%02d:%02d", h, m, s);
    }
}
