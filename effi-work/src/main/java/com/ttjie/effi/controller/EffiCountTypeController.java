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
import com.ttjie.effi.domain.EffiCountType;
import com.ttjie.effi.service.IEffiCountTypeService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工种角度Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/count_type")
public class EffiCountTypeController extends BaseController
{
    @Autowired
    protected IEffiCountTypeService effiCountTypeService;

    /**
     * 查询工种角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_type:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiCountType effiCountType)
    {
        startPage();
        List<EffiCountType> list = effiCountTypeService.selectEffiCountTypeList(effiCountType);
        return getDataTable(list);
    }

    /**
     * 导出工种角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_type:export')")
    @Log(title = "工种角度", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiCountType effiCountType)
    {
        List<EffiCountType> list = effiCountTypeService.selectEffiCountTypeList(effiCountType);
        ExcelUtil<EffiCountType> util = new ExcelUtil<EffiCountType>(EffiCountType.class);
        util.exportExcel(response, list, "工种角度数据");
    }

    /**
     * 获取工种角度详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:count_type:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiCountTypeService.selectEffiCountTypeById(id));
    }

    /**
     * 新增工种角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_type:add')")
    @Log(title = "工种角度", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiCountType effiCountType)
    {
        return toAjax(effiCountTypeService.insertEffiCountType(effiCountType));
    }

    /**
     * 修改工种角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_type:edit')")
    @Log(title = "工种角度", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiCountType effiCountType)
    {
        return toAjax(effiCountTypeService.updateEffiCountType(effiCountType));
    }

    /**
     * 删除工种角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_type:remove')")
    @Log(title = "工种角度", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiCountTypeService.deleteEffiCountTypeByIds(ids));
    }
}
