package com.ttjie.effi.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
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
import com.ttjie.effi.domain.EffiTqAlarm;
import com.ttjie.effi.service.IEffiTqAlarmService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 告警信息Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/tq_alarm")
public class EffiTqAlarmController extends BaseController
{
    @Autowired
    protected IEffiTqAlarmService effiTqAlarmService;

    /**
     * 查询告警信息列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTqAlarm effiTqAlarm)
    {
        startPage();
        List<EffiTqAlarm> list = effiTqAlarmService.selectEffiTqAlarmList(effiTqAlarm);
        return getDataTable(list);
    }



    /**
     * 导出告警信息列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:export')")
    @Log(title = "告警信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTqAlarm effiTqAlarm)
    {
        List<EffiTqAlarm> list = effiTqAlarmService.selectEffiTqAlarmList(effiTqAlarm);
        ExcelUtil<EffiTqAlarm> util = new ExcelUtil<EffiTqAlarm>(EffiTqAlarm.class);
        util.exportExcel(response, list, "告警信息数据");
    }

    /**
     * 获取告警信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTqAlarmService.selectEffiTqAlarmById(id));
    }

    /**
     * 新增告警信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:add')")
    @Log(title = "告警信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTqAlarm effiTqAlarm)
    {
        return toAjax(effiTqAlarmService.insertEffiTqAlarm(effiTqAlarm));
    }

    /**
     * 修改告警信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:edit')")
    @Log(title = "告警信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTqAlarm effiTqAlarm)
    {
        return toAjax(effiTqAlarmService.updateEffiTqAlarm(effiTqAlarm));
    }

    /**
     * 删除告警信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:remove')")
    @Log(title = "告警信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTqAlarmService.deleteEffiTqAlarmByIds(ids));
    }

    @PreAuthorize("@ss.hasPermi('effi:tq_alarm:list')")
    @GetMapping("/queryInOutFenceData/{id}")
    public TableDataInfo queryInOutFenceData(@PathVariable("id") Long id)
    {
        startPage();
        List<EffiTqAlarm> list = effiTqAlarmService.queryInOutFenceData(id);
        return getDataTable(list);
    }
}
