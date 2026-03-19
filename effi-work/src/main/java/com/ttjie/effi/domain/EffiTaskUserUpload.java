package com.ttjie.effi.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ttjie.common.annotation.Excel;
import com.ttjie.common.core.domain.BaseEntity;

/**
 * 员工上传照片对象 effi_task_user_upload
 *
 * @author ttjie
 */
public class EffiTaskUserUpload extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 照片ID */
    private Long photoId;
    /** 工作ID */
    @Excel(name = "工作ID")
    private String jobId;
    /** 员工ID */
    @Excel(name = "员工ID")
    private Long userId;
    /** 照片路径 */
    @Excel(name = "照片路径")
    private String photoPath;
    /** 上传轮次：1=第一次（处理前），2=第二次（处理后） */
    private Integer uploadRound;

    public void setPhotoId(Long photoId)
    {
        this.photoId = photoId;
    }

    public Long getPhotoId()
    {
        return photoId;
    }
    public void setJobId(String jobId)
    {
        this.jobId = jobId;
    }

    public String getJobId()
    {
        return jobId;
    }
    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public Long getUserId()
    {
        return userId;
    }
    public void setPhotoPath(String photoPath)
    {
        this.photoPath = photoPath;
    }

    public String getPhotoPath()
    {
        return photoPath;
    }

    public Integer getUploadRound() {
        return uploadRound;
    }

    public void setUploadRound(Integer uploadRound) {
        this.uploadRound = uploadRound;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("photoId", getPhotoId())
            .append("jobId", getJobId())
            .append("userId", getUserId())
            .append("photoPath", getPhotoPath())
            .toString();
    }
}
