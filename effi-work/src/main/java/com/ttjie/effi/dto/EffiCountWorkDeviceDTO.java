package com.ttjie.effi.dto;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class EffiCountWorkDeviceDTO {
    private String imei;// imei
    private String deviceName;// 设备昵称
    private BigDecimal targetEfficiency;// 目标时效
    private BigDecimal realEfficiency;// 实际时效
    private BigDecimal personalArea;// 负责面积
    private Long stopCount;// 停留次数
    private Long alarmCount;// 警告次数
}
