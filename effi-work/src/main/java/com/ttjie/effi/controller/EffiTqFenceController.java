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
import com.ttjie.effi.domain.EffiTqFence;
import com.ttjie.effi.service.IEffiTqFenceService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 围栏数据Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/fence")
public class EffiTqFenceController extends BaseController
{
    @Autowired
    protected IEffiTqFenceService effiTqFenceService;

    /**
     * 查询围栏数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:fence:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTqFence effiTqFence)
    {
        startPage();
        List<EffiTqFence> list = effiTqFenceService.selectEffiTqFenceList(effiTqFence);
        return getDataTable(list);
    }

    /**
     * 导出围栏数据列表
     */
    @PreAuthorize("@ss.hasPermi('effi:fence:export')")
    @Log(title = "围栏数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTqFence effiTqFence)
    {
        List<EffiTqFence> list = effiTqFenceService.selectEffiTqFenceList(effiTqFence);
        ExcelUtil<EffiTqFence> util = new ExcelUtil<EffiTqFence>(EffiTqFence.class);
        util.exportExcel(response, list, "围栏数据数据");
    }

    /**
     * 获取围栏数据详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:fence:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTqFenceService.selectEffiTqFenceById(id));
    }

    /**
     * 新增围栏数据
     */
    @PreAuthorize("@ss.hasPermi('effi:fence:add')")
    @Log(title = "围栏数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTqFence effiTqFence)
    {
        return toAjax(effiTqFenceService.insertEffiTqFence(effiTqFence));
    }

    /**
     * 修改围栏数据
     */
    @PreAuthorize("@ss.hasPermi('effi:fence:edit')")
    @Log(title = "围栏数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTqFence effiTqFence)
    {
        return toAjax(effiTqFenceService.updateEffiTqFence(effiTqFence));
    }

    /**
     * 删除围栏数据
     */
    @PreAuthorize("@ss.hasPermi('effi:fence:remove')")
    @Log(title = "围栏数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTqFenceService.deleteEffiTqFenceByIds(ids));
    }
}
