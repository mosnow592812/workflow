package com.ttjie.effi.vo;

/**
 * 绿地养护日志月汇总 VO
 */
public class GreenMaintenanceSummaryVO {

    /** 区域ID */
    private String spaceId;
    /** 区域名称 */
    private String spaceTitle;
    /** 工种ID */
    private String typeId;
    /** 工种名称 */
    private String jobTitle;
    /** 年月（yyyy-MM） */
    private String yearMonth;
    /** 工作次数 */
    private Integer workCount;

    public String getSpaceId() { return spaceId; }
    public void setSpaceId(String spaceId) { this.spaceId = spaceId; }

    public String getSpaceTitle() { return spaceTitle; }
    public void setSpaceTitle(String spaceTitle) { this.spaceTitle = spaceTitle; }

    public String getTypeId() { return typeId; }
    public void setTypeId(String typeId) { this.typeId = typeId; }

    public String getJobTitle() { return jobTitle; }
    public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }

    public String getYearMonth() { return yearMonth; }
    public void setYearMonth(String yearMonth) { this.yearMonth = yearMonth; }

    public Integer getWorkCount() { return workCount; }
    public void setWorkCount(Integer workCount) { this.workCount = workCount; }
}
