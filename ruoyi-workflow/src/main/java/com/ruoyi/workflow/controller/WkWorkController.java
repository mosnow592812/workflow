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
import com.ruoyi.workflow.domain.WkWork;
import com.ruoyi.workflow.service.IWkWorkService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 工作内容Controller
 * 
 * @author ruoyi
 */
@RestController
@RequestMapping("/workflow/work")
public class WkWorkController extends BaseController
{
    @Autowired
    private IWkWorkService wkWorkService;

    /**
     * 查询工作内容列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:list')")
    @GetMapping("/list")
    public TableDataInfo list(WkWork wkWork)
    {
        startPage();
        List<WkWork> list = wkWorkService.selectWkWorkList(wkWork);
        return getDataTable(list);
    }

    /**
     * 导出工作内容列表
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:export')")
    @Log(title = "工作内容", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, WkWork wkWork)
    {
        List<WkWork> list = wkWorkService.selectWkWorkList(wkWork);
        ExcelUtil<WkWork> util = new ExcelUtil<WkWork>(WkWork.class);
        util.exportExcel(response, list, "工作内容数据");
    }

    /**
     * 获取工作内容详细信息
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(wkWorkService.selectWkWorkById(id));
    }

    /**
     * 新增工作内容
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:add')")
    @Log(title = "工作内容", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody WkWork wkWork)
    {
        return toAjax(wkWorkService.insertWkWork(wkWork));
    }

    /**
     * 修改工作内容
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:edit')")
    @Log(title = "工作内容", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody WkWork wkWork)
    {
        return toAjax(wkWorkService.updateWkWork(wkWork));
    }

    /**
     * 删除工作内容
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:remove')")
    @Log(title = "工作内容", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(wkWorkService.deleteWkWorkByIds(ids));
    }
        
    /**
     * 获取字典,公用
     */
    @PreAuthorize("@ss.hasPermi('workflow:work:add')")
    @GetMapping(value = "/sys_user/dict")
    public AjaxResult fetchsys_userDict()
    {
        return success(wkWorkService.fetchDict("sys_user"));
    }
}
