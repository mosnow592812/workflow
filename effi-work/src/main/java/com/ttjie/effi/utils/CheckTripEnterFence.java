package com.ttjie.effi.utils;

import com.ttjie.effi.domain.EffiTraTrip;
import com.ttjie.effi.dto.FenceSet;
import com.ttjie.effi.dto.QueryAlarmDTO;
import com.ttjie.effi.dto.QueryTripDTO;
import com.ttjie.effi.mapper.EffiTqAlarmMapper;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * 查询今日行程是否进入电子围栏
 */
public class CheckTripEnterFence {

    @Autowired
    private EffiTqAlarmMapper alarmMapper;

    /**
     * 查询当前行程是否进入指定围栏
     * @param traTrip 行程数据
     * @param fence 指定围栏
     * @return
     */
    public boolean checkIfEntered(EffiTraTrip traTrip, FenceSet fence){
        // 查看当前设备行程数据的开始、结束时间
        // 在此时间内查询当前工作围栏是否有进出围栏警告【有警告代表进出过围栏】
//        Date sTime = traTrip.getStartTime();
//        Date eTime = traTrip.getEndTime();
//        QueryAlarmDTO alarmDTO = new QueryAlarmDTO();
//        alarmDTO.setStartTime(startTime);
//        alarmDTO.setEndTime(endTime);
//        alarmDTO.setAlarmMsg(fenceName);// 围栏
//        List<String> alarmTypes = new ArrayList<>();
//        alarmTypes.add("IN_FENCE");
//        alarmTypes.add("OUT_FENCE");
//        alarmMapper.queryEarlyInFence(alarmDTO);
        return false;
    }
}
