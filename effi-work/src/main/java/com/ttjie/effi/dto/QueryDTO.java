package com.ttjie.effi.dto;

import lombok.Getter;

public class QueryDTO {
    protected String startTime;
    protected String endTime;
    protected String queryStr;
    protected String sortTypeStr;

    public String getStartTime() {
        return startTime;
    }

    public void setStartTime(String startTime) {
        this.startTime = startTime;
    }

    public String getEndTime() {
        return endTime;
    }

    public void setEndTime(String endTime) {
        this.endTime = endTime;
    }

    public String getQueryStr() {
        return queryStr;
    }

    public void setQueryStr(String queryStr) {
        this.queryStr = queryStr;
    }

    public String getSortTypeStr() {
        return sortTypeStr;
    }

    public void setSortTypeStr(String sortTypeStr) {
        this.sortTypeStr = sortTypeStr;
    }
}
