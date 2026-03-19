package com.ttjie.effi.controller.ext;

import com.ttjie.common.annotation.Log;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.effi.domain.EffiTraData;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ttjie.effi.controller.EffiTraDataController;

import java.util.List;

/**
 * 工牌轨迹数据Controller
 * 
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/tra_data")
public class EffiTraDataExtController extends EffiTraDataController {
    /**
     * 按设备IMEI + 日期查询当天轨迹（不分页，按 gps_time 升序）
     * GET /effi/tra_data/track?imei=xxx&date=2026-03-19
     */
    @GetMapping("/track")
    public AjaxResult track(
            @RequestParam("imei") String imei,
            @RequestParam("date") String date) {
        List<EffiTraData> list = effiTraDataService.selectTrackByImeiAndDate(imei, date);
        return AjaxResult.success(list);
    }

    /**
     * 批量插入工牌轨迹数据
     */
    @Log(title = "批量插入工牌轨迹数据")
    @PostMapping("/batchAdd")
    public AjaxResult batchInsert(@RequestBody List<EffiTraData> effiTraDataList)
    {
        logger.info("{}", effiTraDataList.size());
        if(effiTraDataList == null || effiTraDataList.isEmpty()){
            return AjaxResult.error("数据不能为空");
        }
        try {
            for (int i = 0; i < effiTraDataList.size(); i++) {
                EffiTraData data =  effiTraDataList.get(i);
            }
            int rows = effiTraDataService.batchInsert(effiTraDataList);
            return AjaxResult.success("成功新增"+ rows +"条数据");
        } catch (Exception e) {
            logger.error("批量插入失败",e);
            return AjaxResult.error("失败插入",e.getMessage());
        }
    }
}
