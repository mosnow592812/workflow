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
import com.ttjie.effi.domain.EffiCountSpace;
import com.ttjie.effi.service.IEffiCountSpaceService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 场地角度Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/count_space")
public class EffiCountSpaceController extends BaseController
{
    @Autowired
    protected IEffiCountSpaceService effiCountSpaceService;

    /**
     * 查询场地角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_space:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiCountSpace effiCountSpace)
    {
        startPage();
        List<EffiCountSpace> list = effiCountSpaceService.selectEffiCountSpaceList(effiCountSpace);
        return getDataTable(list);
    }

    /**
     * 导出场地角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_space:export')")
    @Log(title = "场地角度", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiCountSpace effiCountSpace)
    {
        List<EffiCountSpace> list = effiCountSpaceService.selectEffiCountSpaceList(effiCountSpace);
        ExcelUtil<EffiCountSpace> util = new ExcelUtil<EffiCountSpace>(EffiCountSpace.class);
        util.exportExcel(response, list, "场地角度数据");
    }

    /**
     * 获取场地角度详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:count_space:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiCountSpaceService.selectEffiCountSpaceById(id));
    }

    /**
     * 新增场地角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_space:add')")
    @Log(title = "场地角度", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiCountSpace effiCountSpace)
    {
        return toAjax(effiCountSpaceService.insertEffiCountSpace(effiCountSpace));
    }

    /**
     * 修改场地角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_space:edit')")
    @Log(title = "场地角度", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiCountSpace effiCountSpace)
    {
        return toAjax(effiCountSpaceService.updateEffiCountSpace(effiCountSpace));
    }

    /**
     * 删除场地角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_space:remove')")
    @Log(title = "场地角度", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiCountSpaceService.deleteEffiCountSpaceByIds(ids));
    }
}
