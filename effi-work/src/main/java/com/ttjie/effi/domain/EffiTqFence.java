package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 围栏数据对象 effi_tq_fence
 *
 * @author ttjie
 */
public class EffiTqFence extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 序号 */
    private Long id;
    /** 围栏名称 */
    @Excel(name = "围栏名称")
    private String fenceName;
    /** 围栏ID */
    @Excel(name = "围栏ID")
    private String fenceId;
    /** 数据 */
    @Excel(name = "数据")
    private String fenceJson;
    /** 类型（circle=圆形,polygon=多边形） */
    @Excel(name = "类型", readConverterExp = "c=ircle=圆形,polygon=多边形")
    private String shape;
    @Excel(name = "围栏面积")
    private double fenceArea;
    /** 用户ID */
    @Excel(name = "用户ID")
    private String userId;
    /** 验证类型 */
    @Excel(name = "验证类型")
    private String validFlag;

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setFenceName(String fenceName)
    {
        this.fenceName = fenceName;
    }

    public String getFenceName()
    {
        return fenceName;
    }
    public void setFenceId(String fenceId)
    {
        this.fenceId = fenceId;
    }

    public String getFenceId()
    {
        return fenceId;
    }
    public void setFenceJson(String fenceJson)
    {
        this.fenceJson = fenceJson;
    }

    public String getFenceJson()
    {
        return fenceJson;
    }
    public void setShape(String shape)
    {
        this.shape = shape;
    }

    public String getShape()
    {
        return shape;
    }
    public void setUserId(String userId)
    {
        this.userId = userId;
    }

    public String getUserId()
    {
        return userId;
    }
    public void setValidFlag(String validFlag)
    {
        this.validFlag = validFlag;
    }

    public String getValidFlag()
    {
        return validFlag;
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
                .append("fenceName", getFenceName())
                .append("fenceId", getFenceId())
                .append("fenceJson", getFenceJson())
                .append("fenceArea", getFenceArea())
                .append("shape", getShape())
                .append("userId", getUserId())
                .append("validFlag", getValidFlag())
                .append("createTime", getCreateTime())
                .toString();
    }
}
