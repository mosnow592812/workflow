package com.ttjie.effi.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 工种类型对象 effi_type
 *
 * @author ttjie
 */
public class EffiType extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;
    /** 工种名称 */
    @Excel(name = "工种名称")
    private String title;
    /** 工种职责 */
    @Excel(name = "工种职责")
    private String job;
    /** 单位时效（米/小时） */
    @Excel(name = "单位时效", readConverterExp = "米=/小时")
    private BigDecimal effic;
    /** 时效说明 */
    @Excel(name = "时效说明")
    private String efficRemark;

    /** 查询参数：任务ID */
    private Long taskId;

    /** 查询参数：工作ID */
    private Long workId;

    /** 查询参数：项目ID */
    private Long projectId;

    /** 查询参数：项目部门ID（sys_dept.dept_id），按部门所属任务筛选工种 */
    private Long deptId;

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
    public void setJob(String job)
    {
        this.job = job;
    }

    public String getJob()
    {
        return job;
    }
    public void setEffic(BigDecimal effic)
    {
        this.effic = effic;
    }

    public BigDecimal getEffic()
    {
        return effic;
    }
    public void setEfficRemark(String efficRemark)
    {
        this.efficRemark = efficRemark;
    }

    public String getEfficRemark()
    {
        return efficRemark;
    }

    public Long getTaskId()
    {
        return taskId;
    }

    public void setTaskId(Long taskId)
    {
        this.taskId = taskId;
    }

    public Long getWorkId()
    {
        return workId;
    }

    public void setWorkId(Long workId)
    {
        this.workId = workId;
    }

    public Long getProjectId()
    {
        return projectId;
    }

    public void setProjectId(Long projectId)
    {
        this.projectId = projectId;
    }

    public Long getDeptId()
    {
        return deptId;
    }

    public void setDeptId(Long deptId)
    {
        this.deptId = deptId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("title", getTitle())
                .append("job", getJob())
                .append("effic", getEffic())
                .append("efficRemark", getEfficRemark())
                .append("createTime", getCreateTime())
                .append("updateTime", getUpdateTime())
                .toString();
    }
}
