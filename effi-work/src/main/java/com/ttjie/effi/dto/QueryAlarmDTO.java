package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.util.Date;
import java.util.List;

@Data
public class QueryAlarmDTO extends QueryDTO{

    protected Long id;
    protected String tqId;
    protected String imei;
    protected String deviceName;
    protected String alarmAddr;
    protected String alarmMsg;
    protected String alarmType;
    protected String latitude;
    protected String longitude;
    protected String deviceSpecies;
    protected String readStatus;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    protected Date alarmTime;
    protected List<String> imeis;
    protected List<String> alarmTypes;

}
