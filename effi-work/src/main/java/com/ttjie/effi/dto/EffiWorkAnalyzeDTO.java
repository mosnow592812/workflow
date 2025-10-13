package com.ttjie.effi.dto;

import com.ttjie.effi.domain.EffiTqAlarm;
import com.ttjie.effi.domain.EffiTraStop;
import com.ttjie.effi.domain.EffiTraTrip;

import java.util.List;

public class EffiWorkAnalyzeDTO {
    private List<EffiTqAlarm> alarmList;// 警告集合【停留，进、出围栏】
    private List<EffiTraTrip> tripList;// 行程列表
    private List<EffiTraStop> stopList;// 停留列表

    public List<EffiTqAlarm> getAlarmList() {
        return alarmList;
    }

    public void setAlarmList(List<EffiTqAlarm> alarmList) {
        this.alarmList = alarmList;
    }

    public List<EffiTraTrip> getTripList() {
        return tripList;
    }

    public void setTripList(List<EffiTraTrip> tripList) {
        this.tripList = tripList;
    }

    public List<EffiTraStop> getStopList() {
        return stopList;
    }

    public void setStopList(List<EffiTraStop> stopList) {
        this.stopList = stopList;
    }
}
