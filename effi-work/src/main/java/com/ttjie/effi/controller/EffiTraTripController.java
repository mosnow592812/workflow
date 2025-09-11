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
import com.ttjie.effi.domain.EffiTraTrip;
import com.ttjie.effi.service.IEffiTraTripService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工牌行程数据Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/tra_trip")
public class EffiTraTripController extends BaseController
{
    @Autowired
    protected IEffiTraTripService effiTraTripService;

    /**
     * 查询工牌行程数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_trip:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTraTrip effiTraTrip)
    {
        startPage();
        List<EffiTraTrip> list = effiTraTripService.selectEffiTraTripList(effiTraTrip);
        return getDataTable(list);
    }

    /**
     * 导出工牌行程数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_trip:export')")
    @Log(title = "工牌行程数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTraTrip effiTraTrip)
    {
        List<EffiTraTrip> list = effiTraTripService.selectEffiTraTripList(effiTraTrip);
        ExcelUtil<EffiTraTrip> util = new ExcelUtil<EffiTraTrip>(EffiTraTrip.class);
        util.exportExcel(response, list, "工牌行程数据数据");
    }

    /**
     * 获取工牌行程数据详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_trip:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTraTripService.selectEffiTraTripById(id));
    }

    /**
     * 新增工牌行程数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_trip:add')")
    @Log(title = "工牌行程数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTraTrip effiTraTrip)
    {
        return toAjax(effiTraTripService.insertEffiTraTrip(effiTraTrip));
    }

    /**
     * 修改工牌行程数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_trip:edit')")
    @Log(title = "工牌行程数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTraTrip effiTraTrip)
    {
        return toAjax(effiTraTripService.updateEffiTraTrip(effiTraTrip));
    }

    /**
     * 删除工牌行程数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_trip:remove')")
    @Log(title = "工牌行程数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTraTripService.deleteEffiTraTripByIds(ids));
    }
}
