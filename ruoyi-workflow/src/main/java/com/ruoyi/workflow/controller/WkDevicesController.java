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
import com.ruoyi.workflow.domain.WkDevices;
import com.ruoyi.workflow.service.IWkDevicesService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 设备列（图强）Controller
 * 
 * @author ruoyi
 */
@RequestMapping("/workflow/devices")
public class WkDevicesController extends BaseController
{
    @Autowired
    protected IWkDevicesService wkDevicesService;

    /**
     * 查询设备列（图强）列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:devices:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkDevices wkDevices)
    {
        startPage();
        List<WkDevices> list = wkDevicesService.selectWkDevicesList(wkDevices);
        return getDataTable(list);
    }

    /**
     * 导出设备列（图强）列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:devices:export')")
    @Log(title = "设备列（图强）", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkDevices wkDevices)
    {
        List<WkDevices> list = wkDevicesService.selectWkDevicesList(wkDevices);
        ExcelUtil<WkDevices> util = new ExcelUtil<WkDevices>(WkDevices.class);
        util.exportExcel(response, list, "设备列（图强）数据");
    }

    /**
     * 获取设备列（图强）详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:devices:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkDevicesService.selectWkDevicesById(id));
    }

    /**
     * 新增设备列（图强）
     */
    @PreAuthorize("@ss.hasPermi('workflow:devices:add')")
    @Log(title = "设备列（图强）", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkDevices wkDevices)
    {
        return toAjax(wkDevicesService.insertWkDevices(wkDevices));
    }

    /**
     * 修改设备列（图强）
     */
    @PreAuthorize("@ss.hasPermi('workflow:devices:edit')")
    @Log(title = "设备列（图强）", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkDevices wkDevices)
    {
        return toAjax(wkDevicesService.updateWkDevices(wkDevices));
    }

    /**
     * 删除设备列（图强）
     */
    @PreAuthorize("@ss.hasPermi('workflow:devices:remove')")
    @Log(title = "设备列（图强）", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkDevicesService.deleteWkDevicesByIds(ids));
    }
}
