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
import com.ttjie.effi.domain.EffiTraData;
import com.ttjie.effi.service.IEffiTraDataService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工牌轨迹数据Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/tra_data")
public class EffiTraDataController extends BaseController
{
    @Autowired
    protected IEffiTraDataService effiTraDataService;

    /**
     * 查询工牌轨迹数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_data:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTraData effiTraData)
    {
        startPage();
        List<EffiTraData> list = effiTraDataService.selectEffiTraDataList(effiTraData);
        return getDataTable(list);
    }

    /**
     * 导出工牌轨迹数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_data:export')")
    @Log(title = "工牌轨迹数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTraData effiTraData)
    {
        List<EffiTraData> list = effiTraDataService.selectEffiTraDataList(effiTraData);
        ExcelUtil<EffiTraData> util = new ExcelUtil<EffiTraData>(EffiTraData.class);
        util.exportExcel(response, list, "工牌轨迹数据数据");
    }

    /**
     * 获取工牌轨迹数据详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_data:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTraDataService.selectEffiTraDataById(id));
    }

    /**
     * 新增工牌轨迹数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_data:add')")
    @Log(title = "工牌轨迹数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTraData effiTraData)
    {
        return toAjax(effiTraDataService.insertEffiTraData(effiTraData));
    }

    /**
     * 修改工牌轨迹数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_data:edit')")
    @Log(title = "工牌轨迹数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTraData effiTraData)
    {
        return toAjax(effiTraDataService.updateEffiTraData(effiTraData));
    }

    /**
     * 删除工牌轨迹数据
     */
    @PreAuthorize("@ss.hasPermi('effi:tra_data:remove')")
    @Log(title = "工牌轨迹数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTraDataService.deleteEffiTraDataByIds(ids));
    }

    /**
     * 批量插入工牌轨迹数据
     */
//    @Log(title = "批量插入工牌轨迹数据")
//    @PostMapping
//    public AjaxResult batchInsert(@RequestBody List<EffiTraData> effiTraData)
//    {
//        return toAjax(effiTraDataService.batchInsert(effiTraData));
//    }
}
