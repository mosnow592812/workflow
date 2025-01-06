package com.ruoyi.workflow.controller;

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
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.workflow.domain.WkAlarm;
import com.ruoyi.workflow.service.IWkAlarmService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 告警信息Controller
 * 
 * @author ruoyi
 */
@RequestMapping("/workflow/tq_alarm")
public class WkAlarmController extends BaseController
{
    @Autowired
    protected IWkAlarmService wkAlarmService;

    /**
     * 查询告警信息列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:tq_alarm:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkAlarm wkAlarm)
    {
        startPage();
        List<WkAlarm> list = wkAlarmService.selectWkAlarmList(wkAlarm);
        return getDataTable(list);
    }

    /**
     * 导出告警信息列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:tq_alarm:export')")
    @Log(title = "告警信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkAlarm wkAlarm)
    {
        List<WkAlarm> list = wkAlarmService.selectWkAlarmList(wkAlarm);
        ExcelUtil<WkAlarm> util = new ExcelUtil<WkAlarm>(WkAlarm.class);
        util.exportExcel(response, list, "告警信息数据");
    }

    /**
     * 获取告警信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:tq_alarm:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkAlarmService.selectWkAlarmById(id));
    }

    /**
     * 新增告警信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:tq_alarm:add')")
    @Log(title = "告警信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkAlarm wkAlarm)
    {
        return toAjax(wkAlarmService.insertWkAlarm(wkAlarm));
    }

    /**
     * 修改告警信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:tq_alarm:edit')")
    @Log(title = "告警信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkAlarm wkAlarm)
    {
        return toAjax(wkAlarmService.updateWkAlarm(wkAlarm));
    }

    /**
     * 删除告警信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:tq_alarm:remove')")
    @Log(title = "告警信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkAlarmService.deleteWkAlarmByIds(ids));
    }
}
