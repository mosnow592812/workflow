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
import com.ttjie.effi.domain.EffiTraStop;
import com.ttjie.effi.service.IEffiTraStopService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工牌轨迹停留数据Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/tra_stop")
public class EffiTraStopController extends BaseController
{
    @Autowired
    protected IEffiTraStopService effiTraStopService;

    /**
     * 查询工牌轨迹停留数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_stop:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTraStop effiTraStop)
    {
        startPage();
        List<EffiTraStop> list = effiTraStopService.selectEffiTraStopList(effiTraStop);
        return getDataTable(list);
    }

    /**
     * 导出工牌轨迹停留数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_stop:export')")
    @Log(title = "工牌轨迹停留数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTraStop effiTraStop)
    {
        List<EffiTraStop> list = effiTraStopService.selectEffiTraStopList(effiTraStop);
        ExcelUtil<EffiTraStop> util = new ExcelUtil<EffiTraStop>(EffiTraStop.class);
        util.exportExcel(response, list, "工牌轨迹停留数据数据");
    }

    /**
     * 获取工牌轨迹停留数据详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_stop:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTraStopService.selectEffiTraStopById(id));
    }

    /**
     * 新增工牌轨迹停留数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_stop:add')")
    @Log(title = "工牌轨迹停留数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTraStop effiTraStop)
    {
        return toAjax(effiTraStopService.insertEffiTraStop(effiTraStop));
    }

    /**
     * 修改工牌轨迹停留数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_stop:edit')")
    @Log(title = "工牌轨迹停留数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTraStop effiTraStop)
    {
        return toAjax(effiTraStopService.updateEffiTraStop(effiTraStop));
    }

    /**
     * 删除工牌轨迹停留数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_stop:remove')")
    @Log(title = "工牌轨迹停留数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTraStopService.deleteEffiTraStopByIds(ids));
    }
}
