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
import com.ttjie.effi.domain.EffiCountDevice;
import com.ttjie.effi.service.IEffiCountDeviceService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 员工角度Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/count_device")
public class EffiCountDeviceController extends BaseController
{
    @Autowired
    protected IEffiCountDeviceService effiCountDeviceService;

    /**
     * 查询员工角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_device:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiCountDevice effiCountDevice)
    {
        startPage();
        List<EffiCountDevice> list = effiCountDeviceService.selectEffiCountDeviceList(effiCountDevice);
        return getDataTable(list);
    }

    /**
     * 导出员工角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_device:export')")
    @Log(title = "员工角度", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiCountDevice effiCountDevice)
    {
        List<EffiCountDevice> list = effiCountDeviceService.selectEffiCountDeviceList(effiCountDevice);
        ExcelUtil<EffiCountDevice> util = new ExcelUtil<EffiCountDevice>(EffiCountDevice.class);
        util.exportExcel(response, list, "员工角度数据");
    }

    /**
     * 获取员工角度详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:count_device:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiCountDeviceService.selectEffiCountDeviceById(id));
    }

    /**
     * 新增员工角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_device:add')")
    @Log(title = "员工角度", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiCountDevice effiCountDevice)
    {
        return toAjax(effiCountDeviceService.insertEffiCountDevice(effiCountDevice));
    }

    /**
     * 修改员工角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_device:edit')")
    @Log(title = "员工角度", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiCountDevice effiCountDevice)
    {
        return toAjax(effiCountDeviceService.updateEffiCountDevice(effiCountDevice));
    }

    /**
     * 删除员工角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_device:remove')")
    @Log(title = "员工角度", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiCountDeviceService.deleteEffiCountDeviceByIds(ids));
    }
}
