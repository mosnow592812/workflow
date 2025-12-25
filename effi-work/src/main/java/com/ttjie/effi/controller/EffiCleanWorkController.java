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
import com.ttjie.effi.domain.EffiCleanWork;
import com.ttjie.effi.service.IEffiCleanWorkService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 保洁工作数据Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/cleanWork")
public class EffiCleanWorkController extends BaseController
{
    @Autowired
    protected IEffiCleanWorkService effiCleanWorkService;

    /**
     * 查询保洁工作数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiCleanWork effiCleanWork)
    {
        startPage();
        List<EffiCleanWork> list = effiCleanWorkService.selectEffiCleanWorkList(effiCleanWork);
        return getDataTable(list);
    }

    /**
     * 导出保洁工作数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:export')")
    @Log(title = "保洁工作数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiCleanWork effiCleanWork)
    {
        List<EffiCleanWork> list = effiCleanWorkService.selectEffiCleanWorkList(effiCleanWork);
        ExcelUtil<EffiCleanWork> util = new ExcelUtil<EffiCleanWork>(EffiCleanWork.class);
        util.exportExcel(response, list, "保洁工作数据数据");
    }

    /**
     * 获取保洁工作数据详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id)
    {
        return success(effiCleanWorkService.selectEffiCleanWorkById(id));
    }

    /**
     * 新增保洁工作数据
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:add')")
    @Log(title = "保洁工作数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiCleanWork effiCleanWork)
    {
        return toAjax(effiCleanWorkService.insertEffiCleanWork(effiCleanWork));
    }

    /**
     * 修改保洁工作数据
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:edit')")
    @Log(title = "保洁工作数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiCleanWork effiCleanWork)
    {
        return toAjax(effiCleanWorkService.updateEffiCleanWork(effiCleanWork));
    }

    /**
     * 删除保洁工作数据
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:remove')")
    @Log(title = "保洁工作数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids)
    {
        return toAjax(effiCleanWorkService.deleteEffiCleanWorkByIds(ids));
    }
        
    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('effi:cleanWork:add')")
    @GetMapping(value = "/effi_tq_devices/dict")
    public AjaxResult fetcheffi_tq_devicesDict()
    {
        return success(effiCleanWorkService.fetchDict("effi_tq_devices"));
    }
}
