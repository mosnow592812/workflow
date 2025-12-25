package com.ttjie.effi.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.*;
import com.ttjie.effi.dto.FenceSet;
import com.ttjie.effi.dto.QueryTripDTO;
import com.ttjie.effi.mapper.*;
import com.ttjie.effi.service.IEffiTraStopService;
import com.ttjie.effi.utils.CheckFenceUtils;
import com.ttjie.effi.utils.ElectronicFenceUtils;
import org.springframework.beans.factory.annotation.Autowired;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 工牌轨迹停留数据Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTraStopServiceImpl implements IEffiTraStopService
{
    @Autowired
    protected EffiTraStopMapper effiTraStopMapper;
    @Autowired
    protected EffiWorkMapper effiWorkMapper;
    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;
    @Autowired
    protected EffiTqFenceMapper effiTqFenceMapper;
    @Autowired
    protected EffiSpaceMapper spaceMapper;
    /**
     * 查询工牌轨迹停留数据
     * 
     * @param id 工牌轨迹停留数据主键
     * @return 工牌轨迹停留数据
     */
    @Override
    public EffiTraStop selectEffiTraStopById(Long id)
    {
        return effiTraStopMapper.selectEffiTraStopById(id);
    }

    /**
     * 查询工牌轨迹停留数据列表
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 工牌轨迹停留数据
     */
    @Override
    public List<EffiTraStop> selectEffiTraStopList(EffiTraStop effiTraStop)
    {
        System.out.println(effiTraStop.getStartTime()+"----------"+effiTraStop.getEndTime());
        return effiTraStopMapper.selectEffiTraStopList(effiTraStop);
    }

    /**
     * 新增工牌轨迹停留数据
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 结果
     */
    @Override
    public int insertEffiTraStop(EffiTraStop effiTraStop)
    {
        return effiTraStopMapper.insertEffiTraStop(effiTraStop);
    }

    /**
     * 修改工牌轨迹停留数据
     * 
     * @param effiTraStop 工牌轨迹停留数据
     * @return 结果
     */
    @Override
    public int updateEffiTraStop(EffiTraStop effiTraStop)
    {
        return effiTraStopMapper.updateEffiTraStop(effiTraStop);
    }

    /**
     * 批量删除工牌轨迹停留数据
     * 
     * @param ids 需要删除的工牌轨迹停留数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraStopByIds(Long[] ids)
    {
        return effiTraStopMapper.deleteEffiTraStopByIds(ids);
    }

    /**
     * 删除工牌轨迹停留数据信息
     * 
     * @param id 工牌轨迹停留数据主键
     * @return 结果
     */
    @Override
    public int deleteEffiTraStopById(Long id)
    {
        return effiTraStopMapper.deleteEffiTraStopById(id);
    }

    /**
     * 查询当日工作停留数据
     * @param id
     * @return
     */
    @Override
    public List<EffiTraStop> queryStopData(Long id) {
        EffiWork work = effiWorkMapper.selectEffiWorkById(id);// 查询工作
        // 查询工作绑定围栏的经纬度坐标点集合

        List<EffiTraStop> effiTraStopList = new ArrayList<EffiTraStop>();
        List<EffiSpace> spaceList = spaceMapper.selectListByIds(work.getSpaceId());

        for (EffiSpace space: spaceList) {
            EffiTqFence fence = effiTqFenceMapper.selectEffiTqFenceByFenceId(space.getFenceId());
            ObjectMapper objectMapper = new ObjectMapper();
            List<FenceSet> fenceJson;
            QueryTripDTO tripDTO = new QueryTripDTO();
            try {
                fenceJson = objectMapper.readValue(fence.getFenceJson(),
                        objectMapper.getTypeFactory().constructCollectionType(List.class, FenceSet.class));
                // 查询出当前工作时间内停留经纬达坐标
                List<EffiTqDevices> devicesList = effiTqDevicesMapper.selectListByIds(work.getDeviceId());
                String startTime = DateUtils.dateTime(work.getStartTime()) + " 00:00:00";
                String endTime = DateUtils.dateTime(work.getEndTime()) + " 23:59:59";
                tripDTO.setStartTime(startTime);
                tripDTO.setEndTime(endTime);
                tripDTO.setImeis(devicesList.stream().map(EffiTqDevices::getImei).collect(Collectors.toList()));
                // 遍历停留坐标点是否位于绑定的围栏中
                ElectronicFenceUtils checkFenceUtils = new ElectronicFenceUtils();
                for (EffiTraStop traStop: effiTraStopMapper.queryStopData(tripDTO)){
                    CheckFenceUtils.FenceCheckResult rayResult = CheckFenceUtils.isPointInFenceWithCoordinateCheck(
                            new FenceSet(Double.parseDouble(traStop.getLongitude()),Double.parseDouble(traStop.getLatitude())), fenceJson);
                    if(rayResult.isInFence()){
                        effiTraStopList.add(traStop);
                    }
                    rayResult.printDebugInfo();
                }
            } catch (JsonProcessingException e) {
                e.printStackTrace();
            }
        }
        return effiTraStopList;
    }


}
