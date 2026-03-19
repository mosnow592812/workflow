package com.ttjie.effi.dto;

import com.ttjie.effi.domain.EffiTaskUserUpload;

import java.util.List;

public class TaskWorkUserDTO {
    private Long userId;
    private String nickName;
    private Integer jobStatus;

    private List<EffiTaskUserUpload> taskUserUploadList;

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public String getNickName() {
        return nickName;
    }

    public void setNickName(String nickName) {
        this.nickName = nickName;
    }

    public Integer getJobStatus() {
        return jobStatus;
    }

    public void setJobStatus(Integer jobStatus) {
        this.jobStatus = jobStatus;
    }

    public List<EffiTaskUserUpload> getTaskUserUploadList() {
        return taskUserUploadList;
    }

    public void setTaskUserUploadList(List<EffiTaskUserUpload> taskUserUploadList) {
        this.taskUserUploadList = taskUserUploadList;
    }
}
