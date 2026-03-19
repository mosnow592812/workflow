package com.ttjie.effi.dto;

import com.ttjie.common.core.domain.entity.SysUser;
import lombok.Data;

import java.util.List;

//workMap = [{jobName:'松土',user:[{userId:1,nickName:'绿化'},{userId:1,nickName:'绿化'}]}]
public class workMapDTO {
    private String jobName;
    private String jobId;
    private List<TaskWorkUserDTO> taskWorkUserDTOList;
    private List<SysUser> userList;

    public String getJobId() {
        return jobId;
    }

    public void setJobId(String jobId) {
        this.jobId = jobId;
    }

    public String getJobName() {
        return jobName;
    }

    public void setJobName(String jobName) {
        this.jobName = jobName;
    }

    public List<TaskWorkUserDTO> getTaskWorkUserDTOList() {
        return taskWorkUserDTOList;
    }

    public void setTaskWorkUserDTOList(List<TaskWorkUserDTO> taskWorkUserDTOList) {
        this.taskWorkUserDTOList = taskWorkUserDTOList;
    }

    public List<SysUser> getUserList() {
        return userList;
    }

    public void setUserList(List<SysUser> userList) {
        this.userList = userList;
    }

    @Override
    public String toString() {
        return "workMapDTO{" +
                "jobName='" + jobName + '\'' +
                ", userList=" + userList +
                '}';
    }
}
