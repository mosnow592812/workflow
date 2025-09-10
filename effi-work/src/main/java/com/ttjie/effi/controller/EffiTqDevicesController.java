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
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.service.IEffiTqDevicesService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 用户列表Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/devices")
public class EffiTqDevicesController extends BaseController
{
    @Autowired
    protected IEffiTqDevicesService effiTqDevicesService;

    /**
     * 查询用户列表列表
     */
    @PreAuthorize("@ss.hasPermi('effi:devices:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTqDevices effiTqDevices)
    {
        startPage();
        List<EffiTqDevices> list = effiTqDevicesService.selectEffiTqDevicesList(effiTqDevices);
        return getDataTable(list);
    }

    /**
     * 导出用户列表列表
     */
    @PreAuthorize("@ss.hasPermi('effi:devices:export')")
    @Log(title = "用户列表", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTqDevices effiTqDevices)
    {
        List<EffiTqDevices> list = effiTqDevicesService.selectEffiTqDevicesList(effiTqDevices);
        ExcelUtil<EffiTqDevices> util = new ExcelUtil<EffiTqDevices>(EffiTqDevices.class);
        util.exportExcel(response, list, "用户列表数据");
    }

    /**
     * 获取用户列表详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:devices:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTqDevicesService.selectEffiTqDevicesById(id));
    }

    /**
     * 新增用户列表
     */
    @PreAuthorize("@ss.hasPermi('effi:devices:add')")
    @Log(title = "用户列表", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTqDevices effiTqDevices)
    {
        return toAjax(effiTqDevicesService.insertEffiTqDevices(effiTqDevices));
    }

    /**
     * 修改用户列表
     */
    @PreAuthorize("@ss.hasPermi('effi:devices:edit')")
    @Log(title = "用户列表", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTqDevices effiTqDevices)
    {
        return toAjax(effiTqDevicesService.updateEffiTqDevices(effiTqDevices));
    }

    /**
     * 删除用户列表
     */
    @PreAuthorize("@ss.hasPermi('effi:devices:remove')")
    @Log(title = "用户列表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTqDevicesService.deleteEffiTqDevicesByIds(ids));
    }
}
