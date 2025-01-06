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
import com.ruoyi.workflow.domain.WkFence;
import com.ruoyi.workflow.service.IWkFenceService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 围栏数据（图强）Controller
 * 
 * @author ruoyi
 */
@RequestMapping("/workflow/fence")
public class WkFenceController extends BaseController
{
    @Autowired
    protected IWkFenceService wkFenceService;

    /**
     * 查询围栏数据（图强）列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:fence:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkFence wkFence)
    {
        startPage();
        List<WkFence> list = wkFenceService.selectWkFenceList(wkFence);
        return getDataTable(list);
    }

    /**
     * 导出围栏数据（图强）列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:fence:export')")
    @Log(title = "围栏数据（图强）", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkFence wkFence)
    {
        List<WkFence> list = wkFenceService.selectWkFenceList(wkFence);
        ExcelUtil<WkFence> util = new ExcelUtil<WkFence>(WkFence.class);
        util.exportExcel(response, list, "围栏数据（图强）数据");
    }

    /**
     * 获取围栏数据（图强）详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:fence:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkFenceService.selectWkFenceById(id));
    }

    /**
     * 新增围栏数据（图强）
     */
    @PreAuthorize("@ss.hasPermi('workflow:fence:add')")
    @Log(title = "围栏数据（图强）", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkFence wkFence)
    {
        return toAjax(wkFenceService.insertWkFence(wkFence));
    }

    /**
     * 修改围栏数据（图强）
     */
    @PreAuthorize("@ss.hasPermi('workflow:fence:edit')")
    @Log(title = "围栏数据（图强）", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkFence wkFence)
    {
        return toAjax(wkFenceService.updateWkFence(wkFence));
    }

    /**
     * 删除围栏数据（图强）
     */
    @PreAuthorize("@ss.hasPermi('workflow:fence:remove')")
    @Log(title = "围栏数据（图强）", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkFenceService.deleteWkFenceByIds(ids));
    }
}
