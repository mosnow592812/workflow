package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 场地角度对象 effi_count_space
 *
 * @author ttjie
 */
public class EffiCountSpace extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;
    /** work-id */
    @Excel(name = "work-id")
    private Long workId;
    /** user-id */
    @Excel(name = "user-id")
    private Long userId;
    /** type-id */
    @Excel(name = "type-id")
    private Long typeId;
    /** space-id */
    @Excel(name = "space-id")
    private Long spaceId;
    /** 工作面积 */
    @Excel(name = "工作面积")
    private Long spaceArea;
    /** 负责面积 */
    @Excel(name = "负责面积")
    private Long chargeArea;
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
    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public Long getUserId()
    {
        return userId;
    }
    public void setTypeId(Long typeId)
    {
        this.typeId = typeId;
    }

    public Long getTypeId()
    {
        return typeId;
    }
    public void setSpaceId(Long spaceId)
    {
        this.spaceId = spaceId;
    }

    public Long getSpaceId()
    {
        return spaceId;
    }
    public void setSpaceArea(Long spaceArea)
    {
        this.spaceArea = spaceArea;
    }

    public Long getSpaceArea()
    {
        return spaceArea;
    }
    public void setChargeArea(Long chargeArea)
    {
        this.chargeArea = chargeArea;
    }

    public Long getChargeArea()
    {
        return chargeArea;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("workId", getWorkId())
            .append("userId", getUserId())
            .append("typeId", getTypeId())
            .append("spaceId", getSpaceId())
            .append("spaceArea", getSpaceArea())
            .append("chargeArea", getChargeArea())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
