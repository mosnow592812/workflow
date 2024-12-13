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
import com.ruoyi.workflow.domain.WkWorkAlarm;
import com.ruoyi.workflow.service.IWkWorkAlarmService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 工作告警Controller
 * 
 * @author ruoyi
 */
@RestController
@RequestMapping("/workflow/alarm")
public class WkWorkAlarmController extends BaseController
{
    @Autowired
    private IWkWorkAlarmService wkWorkAlarmService;

    /**
     * 查询工作告警列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:alarm:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkWorkAlarm wkWorkAlarm)
    {
        startPage();
        List<WkWorkAlarm> list = wkWorkAlarmService.selectWkWorkAlarmList(wkWorkAlarm);
        return getDataTable(list);
    }

    /**
     * 导出工作告警列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:alarm:export')")
    @Log(title = "工作告警", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkWorkAlarm wkWorkAlarm)
    {
        List<WkWorkAlarm> list = wkWorkAlarmService.selectWkWorkAlarmList(wkWorkAlarm);
        ExcelUtil<WkWorkAlarm> util = new ExcelUtil<WkWorkAlarm>(WkWorkAlarm.class);
        util.exportExcel(response, list, "工作告警数据");
    }

    /**
     * 获取工作告警详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:alarm:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkWorkAlarmService.selectWkWorkAlarmById(id));
    }

    /**
     * 新增工作告警
     */
    @PreAuthorize("@ss.hasPermi('workflow:alarm:add')")
    @Log(title = "工作告警", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkWorkAlarm wkWorkAlarm)
    {
        return toAjax(wkWorkAlarmService.insertWkWorkAlarm(wkWorkAlarm));
    }

    /**
     * 修改工作告警
     */
    @PreAuthorize("@ss.hasPermi('workflow:alarm:edit')")
    @Log(title = "工作告警", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkWorkAlarm wkWorkAlarm)
    {
        return toAjax(wkWorkAlarmService.updateWkWorkAlarm(wkWorkAlarm));
    }

    /**
     * 删除工作告警
     */
    @PreAuthorize("@ss.hasPermi('workflow:alarm:remove')")
    @Log(title = "工作告警", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkWorkAlarmService.deleteWkWorkAlarmByIds(ids));
    }
}
