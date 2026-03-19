package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工作场地对象 effi_space
 *
 * @author ttjie
 */
public class EffiSpace extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 场地名称 */
    @Excel(name = "场地名称")
    private String title;
    /** 围栏ID */
    @Excel(name = "围栏ID")
    private String fenceId;
    /** 围栏名称 */
    private String fenceName;
    private Long deptId;
    private String inspector;
    /** 部门名称（项目名称） */
    private String deptName;
    /** 土地等级 */
    private String landGrade;
    /** 土地面积 */
    private double fenceArea;

    public void setFenceName(String fenceName) {
        this.fenceName = fenceName;
    }

    public Long getDeptId() {
        return deptId;
    }

    public void setDeptId(Long deptId) {
        this.deptId = deptId;
    }

    public String getInspector() {
        return inspector;
    }

    public void setInspector(String inspector) {
        this.inspector = inspector;
    }

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setTitle(String title)
    {
        this.title = title;
    }

    public String getTitle()
    {
        return title;
    }
    public void setFenceId(String fenceId)
    {
        this.fenceId = fenceId;
    }

    public String getFenceId()
    {
        return fenceId;
    }
    /** 围栏名称 */
    public String getFenceName() {
        return fenceName;
    }

    public String getDeptName() {
        return deptName;
    }

    public void setDeptName(String deptName) {
        this.deptName = deptName;
    }

    public String getLandGrade() {
        return landGrade;
    }

    public void setLandGrade(String landGrade) {
        this.landGrade = landGrade;
    }

    public double getFenceArea() {
        return fenceArea;
    }

    public void setFenceArea(double fenceArea) {
        this.fenceArea = fenceArea;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("title", getTitle())
            .append("fenceId", getFenceId())
            .append("remark", getRemark())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
