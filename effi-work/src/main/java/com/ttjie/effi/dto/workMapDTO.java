package com.ttjie.effi.dto;

import com.ttjie.common.core.domain.entity.SysUser;
import lombok.Data;

import java.util.List;

//workMap = [{jobName:'松土',user:[{userId:1,nickName:'绿化'},{userId:1,nickName:'绿化'}]}]
public class workMapDTO {
    private String jobName;
    private List<SysUser> userList;

    public String getTitle() {
        return jobName;
    }

    public void setTitle(String jobName) {
        this.jobName = jobName;
    }

    public List<SysUser> getUser() {
        return userList;
    }

    public void setUser(List<SysUser> userList) {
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
