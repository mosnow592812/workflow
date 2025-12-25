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
import com.ttjie.effi.domain.EffiType;
import com.ttjie.effi.service.IEffiTypeService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工种类型Controller
 *
 * @author ttjie
 */
@RequestMapping("/effi/effi_type")
public class EffiTypeController extends BaseController
{
    @Autowired
    protected IEffiTypeService effiTypeService;

    /**
     * 查询工种类型列表
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiType effiType)
    {
        startPage();
        List<EffiType> list = effiTypeService.selectEffiTypeList(effiType);
        return getDataTable(list);
    }

    /**
     * 导出工种类型列表
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:export')")
    @Log(title = "工种类型", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiType effiType)
    {
        List<EffiType> list = effiTypeService.selectEffiTypeList(effiType);
        ExcelUtil<EffiType> util = new ExcelUtil<EffiType>(EffiType.class);
        util.exportExcel(response, list, "工种类型数据");
    }

    /**
     * 获取工种类型详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTypeService.selectEffiTypeById(id));
    }

    /**
     * 新增工种类型
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:add')")
    @Log(title = "工种类型", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiType effiType)
    {
        return toAjax(effiTypeService.insertEffiType(effiType));
    }

    /**
     * 修改工种类型
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:edit')")
    @Log(title = "工种类型", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiType effiType)
    {
        return toAjax(effiTypeService.updateEffiType(effiType));
    }

    /**
     * 删除工种类型
     */
    @PreAuthorize("@ss.hasPermi('effi:effi_type:remove')")
    @Log(title = "工种类型", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTypeService.deleteEffiTypeByIds(ids));
    }
}
