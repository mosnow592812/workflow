package com.ruoyi.workflow.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 工作指标对象 wk_work_norm
 * 
 * @author ruoyi
 */
public class WkWorkNorm extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    private Long id;

    /** 工作ID */
    @Excel(name = "工作ID")
    private Long workId;

    /** 指标类型（1=进出围栏,2=上传照片和定位） */
    @Excel(name = "指标类型", readConverterExp = "1==进出围栏,2=上传照片和定位")
    private String type;

    /** 指标对象（围栏ID，或其他值） */
    @Excel(name = "指标对象", readConverterExp = "围=栏ID，或其他值")
    private String typeObj;

    /** 删除标志（0=代表存在,2=代表删除） */
    private String delFlag;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }
    public void setWorkId(Long workId) 
    {
        this.workId = workId;
    }

    public Long getWorkId() 
    {
        return workId;
    }
    public void setType(String type) 
    {
        this.type = type;
    }

    public String getType() 
    {
        return type;
    }
    public void setTypeObj(String typeObj) 
    {
        this.typeObj = typeObj;
    }

    public String getTypeObj() 
    {
        return typeObj;
    }
    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("workId", getWorkId())
            .append("type", getType())
            .append("typeObj", getTypeObj())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
