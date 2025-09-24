package com.ttjie.effi.controller.ext;

import com.ttjie.common.core.page.TableDataInfo;
import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.*;
import com.ttjie.effi.dto.EffiCountWorkDTO;
import com.ttjie.effi.dto.EffiCountWorkDeviceDTO;
import com.ttjie.effi.mapper.EffiTqAlarmMapper;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.mapper.EffiTraStopMapper;
import com.ttjie.effi.service.IEffiWorkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ttjie.effi.controller.EffiCountWorkController;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * 工作角度Controller
 * 
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/count_work")
public class EffiCountWorkExtController extends EffiCountWorkController {

    private static final int WORK_TIME = 8;

    @Autowired
    protected IEffiWorkService effiWorkService;

    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;

    @Autowired
    protected EffiTqAlarmMapper effiTqAlarmMapper;

    @Autowired
    protected EffiTraStopMapper effiTraStopMapper;
    /**
     * 查询工作内容（员工/工种/围栏）列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:list')")
    @GetMapping("/queryList")
    public TableDataInfo queryList(EffiCountWork EffiCountWork)
    {
        startPage();
        EffiWork effiWork = new EffiWork();
        effiWork.setTitle(EffiCountWork.getWorkName());// 工作名称
        List<EffiWork> list = effiWorkService.selectEffiWorkList(effiWork);
//        list.forEach(work->{
//            String[] split = work.getDeviceId().split("\\,");
//            BigDecimal fenceArea = new BigDecimal(String.valueOf(work.getFenceArea())); // 围栏面积
//            BigDecimal workerNum = new BigDecimal(String.valueOf(split.length)); // 员工数
//            BigDecimal workTime = new BigDecimal(String.valueOf(WORK_TIME)); // 每日工作时间
//            BigDecimal workEffic = new BigDecimal(String.valueOf(work.getEffic())); // 工种效率
//            List<EffiTqDevices> devicesList = effiTqDevicesMapper.selectListByIds(work.getDeviceId());
//            work.setDeviceList(devicesList);
//        });
        return getDataTable(countWorkConvert(list));
    }

    public List<EffiCountWorkDTO> countWorkConvert(List<EffiWork> list){
        List<EffiCountWorkDTO> convertList = new ArrayList<EffiCountWorkDTO>();
        list.forEach(work->{
            EffiCountWorkDTO dto = new EffiCountWorkDTO();
            dto.setId(work.getId());
            dto.setWorkName(work.getTitle());
            dto.setWorkArea(new BigDecimal(String.valueOf(work.getFenceArea())).setScale(2, BigDecimal.ROUND_HALF_UP));
            dto.setStartTime(work.getStartTime());
            dto.setEndTime(work.getEndTime());
            int workNum = work.getDeviceId().split("\\,").length;
            BigDecimal fenceArea = new BigDecimal(String.valueOf(work.getFenceArea())); // 围栏面积
            BigDecimal workerNum = new BigDecimal(String.valueOf(workNum)); // 员工数
            BigDecimal workEffic = new BigDecimal(String.valueOf(work.getEffic())); // 工种效率
            new Date(String.valueOf(work.getStartTime())).getTime();
            BigDecimal diffDays = new BigDecimal(String.valueOf(DateUtils.differentDaysByMillisecond(work.getStartTime(), work.getEndTime())));// 时间完成天数
            List<EffiCountWorkDeviceDTO> effiCountWorkDeviceDTOList = new ArrayList<>();
            effiTqDevicesMapper.selectListByIds(work.getDeviceId()).forEach(devices->{
                EffiCountWorkDeviceDTO deviceDTO = new EffiCountWorkDeviceDTO();
                deviceDTO.setImei(devices.getImei());
                deviceDTO.setDeviceName(devices.getDeviceName());
                deviceDTO.setTargetEfficiency(workEffic);// 目标时效
                BigDecimal personalArea = fenceArea.divide(workerNum, 2, RoundingMode.HALF_UP);
                deviceDTO.setRealEfficiency(personalArea.divide(diffDays, 2, RoundingMode.UP));// 实际时效
                deviceDTO.setPersonalArea(personalArea);// 人均面积
                EffiTqAlarm effiTqAlarm = new EffiTqAlarm();
                effiTqAlarm.setImei(devices.getImei());
                effiTqAlarm.setAlarmTime(work.getStartTime());// 开始时间
                Long alarmCount = effiTqAlarmMapper.selectEffiTqAlarmList(effiTqAlarm).stream().count();
                deviceDTO.setAlarmCount(alarmCount);// 警告次数
                EffiTraStop effiTraStop = new EffiTraStop();
                effiTraStop.setImei(devices.getImei());
                effiTraStop.setStayTime(work.getStartTime().getTime());
                effiTraStop.setStartTime(work.getStartTime());
                effiTraStop.setEndTime(work.getEndTime());
                Long stopCount = effiTraStopMapper.selectEffiTraStopList(effiTraStop).stream().count();
                deviceDTO.setStopCount(stopCount);// 停留次数
                effiCountWorkDeviceDTOList.add(deviceDTO);
            });
            dto.setDeviceDTOList(effiCountWorkDeviceDTOList);
            convertList.add(dto);
        });
        return convertList;
    }
}
