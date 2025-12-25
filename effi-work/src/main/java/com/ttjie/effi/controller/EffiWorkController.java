package com.ttjie.effi.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ttjie.effi.domain.EffiTqAlarm;
import com.ttjie.effi.domain.EffiTraStop;
import com.ttjie.effi.domain.EffiTraTrip;
import com.ttjie.effi.dto.EffiWorkAnalyzeDTO;
import com.ttjie.effi.service.IEffiTqAlarmService;
import com.ttjie.effi.service.IEffiTraStopService;
import com.ttjie.effi.service.IEffiTraTripService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ttjie.common.annotation.Log;
import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.enums.BusinessType;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.service.IEffiWorkService;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工作内容（员工/工种/围栏）Controller
 *
 * @author ttjie
 */
@RequestMapping("/effi/work")
public class EffiWorkController extends BaseController
{
    @Autowired
    protected IEffiWorkService effiWorkService;

    @Autowired
    protected IEffiTqAlarmService effiTqAlarmService;

    @Autowired
    protected IEffiTraTripService effiTraTripService;

    @Autowired
    protected IEffiTraStopService effiTraStopService;

    /**
     * 查询工作内容（员工/工种/围栏）列表
     */
    @PreAuthorize("@ss.hasPermi('effi:work:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiWork effiWork)
    {
        startPage();
        List<EffiWork> list = effiWorkService.selectEffiWorkList(effiWork);
        return getDataTable(list);
    }

    /**
     * 导出工作内容（员工/工种/围栏）列表
     */
    @PreAuthorize("@ss.hasPermi('effi:work:export')")
    @Log(title = "工作内容（员工/工种/围栏）", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiWork effiWork)
    {
        List<EffiWork> list = effiWorkService.selectEffiWorkList(effiWork);
        ExcelUtil<EffiWork> util = new ExcelUtil<EffiWork>(EffiWork.class);
        util.exportExcel(response, list, "工作内容（员工/工种/围栏）数据");
    }

    /**
     * 获取工作内容（员工/工种/围栏）详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:work:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiWorkService.selectEffiWorkById(id));
    }

    /**
     * 新增工作内容（员工/工种/围栏）
     */
    @PreAuthorize("@ss.hasPermi('effi:work:add')")
    @Log(title = "工作内容（员工/工种/围栏）", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiWork effiWork)
    {


        return toAjax(effiWorkService.insertEffiWork(effiWork));
    }

    /**
     * 修改工作内容（员工/工种/围栏）
     */
    @PreAuthorize("@ss.hasPermi('effi:work:edit')")
    @Log(title = "工作内容（员工/工种/围栏）", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiWork effiWork)
    {
        return toAjax(effiWorkService.updateEffiWork(effiWork));
    }

    /**
     * 删除工作内容（员工/工种/围栏）
     */
    @PreAuthorize("@ss.hasPermi('effi:work:remove')")
    @Log(title = "工作内容（员工/工种/围栏）", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiWorkService.deleteEffiWorkByIds(ids));
    }

    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('effi:work:add')")
    @GetMapping(value = "/effi_type/dict")
    public AjaxResult fetcheffi_typeDict()
    {
        return success(effiWorkService.fetchDict("effi_type"));
    }

    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('effi:work:add')")
    @GetMapping(value = "/effi_tq_devices/dict")
    public AjaxResult fetcheffi_tq_devicesDict()
    {
        return success(effiWorkService.fetchDict("effi_tq_devices"));
    }

    /**
     * 获取字典,公用
     */
//    @PreAuthorize("@ss.hasPermi('effi:work:add')")
//    @GetMapping(value = "/effi_tq_fence/dict")
//    public AjaxResult fetcheffi_tq_fenceDict()
//    {
//        return success(effiWorkService.fetchDict("effi_tq_fence"));
//    }
    @PreAuthorize("@ss.hasPermi('effi:work:add')")
    @GetMapping(value = "/effi_tq_fence/dict")
    public AjaxResult fetcheffi_tq_fenceDict()
    {
        return success(effiWorkService.fetchDict("effi_space"));
    }

    /**
     * 获取工作分析数据
     * @param id
     * @return
     */
    @PreAuthorize("@ss.hasPermi('effi:work:query')")
    @GetMapping(value = "/queryWorkAnalyzeInfo/{id}")
    public AjaxResult getWorkAnalyzeInfo(@PathVariable("id") Long id)
    {
        EffiWorkAnalyzeDTO analyzeDTO = new EffiWorkAnalyzeDTO();
        // 查询工作的
        List<EffiTqAlarm> list = effiTqAlarmService.queryInOutFenceData(id);// 警告数据
        // 查询当日行程及行程统计数据：总行程（总时间、总里程）
        List<EffiTraTrip> tripList = effiTraTripService.queryTripData(id);
        // 查询当日工作停留数据
        List<EffiTraStop> stopList = effiTraStopService.queryStopData(id);
        analyzeDTO.setAlarmList(list);
        analyzeDTO.setTripList(tripList);
        analyzeDTO.setStopList(stopList);
        return success(analyzeDTO);
    }
}
