package com.ttjie.effi.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

@Data
public class EffiCountWorkDTO {

    private Long id;
    private String workName;
    private BigDecimal workArea;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;
    private List<EffiCountWorkDeviceDTO> deviceDTOList;
}
