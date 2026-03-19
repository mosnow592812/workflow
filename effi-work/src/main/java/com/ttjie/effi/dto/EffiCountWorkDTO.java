package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

public class EffiCountWorkDTO {

    private Long id;
    private String workName;
    private BigDecimal workArea;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;
    private List<EffiCountWorkDeviceDTO> deviceDTOList;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getWorkName() {
        return workName;
    }

    public void setWorkName(String workName) {
        this.workName = workName;
    }

    public BigDecimal getWorkArea() {
        return workArea;
    }

    public void setWorkArea(BigDecimal workArea) {
        this.workArea = workArea;
    }

    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getEndTime() {
        return endTime;
    }

    public void setEndTime(Date endTime) {
        this.endTime = endTime;
    }

    public List<EffiCountWorkDeviceDTO> getDeviceDTOList() {
        return deviceDTOList;
    }

    public void setDeviceDTOList(List<EffiCountWorkDeviceDTO> deviceDTOList) {
        this.deviceDTOList = deviceDTOList;
    }
}
