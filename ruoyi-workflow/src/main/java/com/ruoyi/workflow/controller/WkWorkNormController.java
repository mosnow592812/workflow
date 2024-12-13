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
import com.ruoyi.workflow.domain.WkWorkNorm;
import com.ruoyi.workflow.service.IWkWorkNormService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 工作指标Controller
 * 
 * @author ruoyi
 */
@RestController
@RequestMapping("/workflow/norm")
public class WkWorkNormController extends BaseController
{
    @Autowired
    private IWkWorkNormService wkWorkNormService;

    /**
     * 查询工作指标列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkWorkNorm wkWorkNorm)
    {
        startPage();
        List<WkWorkNorm> list = wkWorkNormService.selectWkWorkNormList(wkWorkNorm);
        return getDataTable(list);
    }

    /**
     * 导出工作指标列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:export')")
    @Log(title = "工作指标", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkWorkNorm wkWorkNorm)
    {
        List<WkWorkNorm> list = wkWorkNormService.selectWkWorkNormList(wkWorkNorm);
        ExcelUtil<WkWorkNorm> util = new ExcelUtil<WkWorkNorm>(WkWorkNorm.class);
        util.exportExcel(response, list, "工作指标数据");
    }

    /**
     * 获取工作指标详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkWorkNormService.selectWkWorkNormById(id));
    }

    /**
     * 新增工作指标
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:add')")
    @Log(title = "工作指标", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkWorkNorm wkWorkNorm)
    {
        return toAjax(wkWorkNormService.insertWkWorkNorm(wkWorkNorm));
    }

    /**
     * 修改工作指标
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:edit')")
    @Log(title = "工作指标", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkWorkNorm wkWorkNorm)
    {
        return toAjax(wkWorkNormService.updateWkWorkNorm(wkWorkNorm));
    }

    /**
     * 删除工作指标
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:remove')")
    @Log(title = "工作指标", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkWorkNormService.deleteWkWorkNormByIds(ids));
    }
        
    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('workflow:norm:add')")
    @GetMapping(value = "/wk_work/dict")
    public AjaxResult fetchwk_workDict()
    {
        return success(wkWorkNormService.fetchDict("wk_work"));
    }
}
