package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

import java.util.Date;

/**
 * 批量操作记录对象 effi_batch_log
 *
 * @author ttjie
 */
public class EffiBatchLog extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;
    /** 操作id */
    private String operationNo;
    /** 模块名称 */
    @Excel(name = "模块名称")
    private String moduleName;
    /** 目标表名 */
    @Excel(name = "目标表名")
    private String targetTable;
    /** 批量操作类型 */
    @Excel(name = "批量操作类型")
    private String operationType;
    /** 本次操作记录数 */
    @Excel(name = "本次操作记录数")
    private Long totalCount;
    /** 成功处理记录数 */
    @Excel(name = "成功处理记录数")
    private Long successCount;
    /** 失败处理记录数 */
    @Excel(name = "失败处理记录数")
    private Long failCount;

    @Excel(name = "操作时间")
    private Date createTime;
    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setOperationNo(String operationNo)
    {
        this.operationNo = operationNo;
    }

    public String getOperationNo()
    {
        return operationNo;
    }
    public void setModuleName(String moduleName)
    {
        this.moduleName = moduleName;
    }

    public String getModuleName()
    {
        return moduleName;
    }
    public void setTargetTable(String targetTable)
    {
        this.targetTable = targetTable;
    }

    public String getTargetTable()
    {
        return targetTable;
    }
    public void setOperationType(String operationType)
    {
        this.operationType = operationType;
    }

    public String getOperationType()
    {
        return operationType;
    }
    public void setTotalCount(Long totalCount)
    {
        this.totalCount = totalCount;
    }

    public Long getTotalCount()
    {
        return totalCount;
    }
    public void setSuccessCount(Long successCount)
    {
        this.successCount = successCount;
    }

    public Long getSuccessCount()
    {
        return successCount;
    }
    public void setFailCount(Long failCount)
    {
        this.failCount = failCount;
    }

    public Long getFailCount()
    {
        return failCount;
    }

    @Override
    public Date getCreateTime() { return createTime; }

    @Override
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("operationNo", getOperationNo())
            .append("moduleName", getModuleName())
            .append("targetTable", getTargetTable())
            .append("operationType", getOperationType())
            .append("totalCount", getTotalCount())
            .append("successCount", getSuccessCount())
            .append("failCount", getFailCount())
            .append("createTime", getCreateTime())
            .toString();
    }
}
