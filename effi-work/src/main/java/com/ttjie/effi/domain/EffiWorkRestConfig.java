package com.ttjie.effi.domain;

import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工作时间/午休配置 effi_work_rest_config
 *
 * @author ttjie
 */
public class EffiWorkRestConfig extends BaseEntity {

    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 配置名称 */
    @Excel(name = "配置名称")
    private String configName;

    /** 上班开始时间 HH:mm */
    @Excel(name = "上班开始")
    private String workStart;

    /** 下班结束时间 HH:mm */
    @Excel(name = "下班结束")
    private String workEnd;

    /** 午休开始时间 HH:mm */
    @Excel(name = "午休开始")
    private String restStart;

    /** 午休结束时间 HH:mm */
    @Excel(name = "午休结束")
    private String restEnd;

    /** 是否默认 0=否 1=是 */
    private String isDefault;

    /** 状态 0=正常 1=停用 */
    private String status;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getConfigName() { return configName; }
    public void setConfigName(String configName) { this.configName = configName; }

    public String getWorkStart() { return workStart; }
    public void setWorkStart(String workStart) { this.workStart = workStart; }

    public String getWorkEnd() { return workEnd; }
    public void setWorkEnd(String workEnd) { this.workEnd = workEnd; }

    public String getRestStart() { return restStart; }
    public void setRestStart(String restStart) { this.restStart = restStart; }

    public String getRestEnd() { return restEnd; }
    public void setRestEnd(String restEnd) { this.restEnd = restEnd; }

    public String getIsDefault() { return isDefault; }
    public void setIsDefault(String isDefault) { this.isDefault = isDefault; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
