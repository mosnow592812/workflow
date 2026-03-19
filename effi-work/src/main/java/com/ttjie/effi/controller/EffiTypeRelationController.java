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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ttjie.common.annotation.Log;
import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.enums.BusinessType;
import com.ttjie.effi.domain.EffiTypeRelation;
import com.ttjie.effi.service.IEffiTypeRelationService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工种关联关系Controller
 * 
 * @author ttjie
 * @date 2026-02-13
 */
@RequestMapping("/effi/type_relation")
public class EffiTypeRelationController extends BaseController
{
    @Autowired
    private IEffiTypeRelationService effiTypeRelationService;

    /**
     * 查询工种关联关系列表
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTypeRelation effiTypeRelation)
    {
        startPage();
        List<EffiTypeRelation> list = effiTypeRelationService.selectEffiTypeRelationList(effiTypeRelation);
        return getDataTable(list);
    }

    /**
     * 导出工种关联关系列表
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:export')")
    @Log(title = "工种关联关系", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTypeRelation effiTypeRelation)
    {
        List<EffiTypeRelation> list = effiTypeRelationService.selectEffiTypeRelationList(effiTypeRelation);
        ExcelUtil<EffiTypeRelation> util = new ExcelUtil<EffiTypeRelation>(EffiTypeRelation.class);
        util.exportExcel(response, list, "工种关联关系数据");
    }

    /**
     * 获取工种关联关系详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiTypeRelationService.selectEffiTypeRelationById(id));
    }

    /**
     * 新增工种关联关系
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:add')")
    @Log(title = "工种关联关系", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTypeRelation effiTypeRelation)
    {
        return toAjax(effiTypeRelationService.insertEffiTypeRelation(effiTypeRelation));
    }

    /**
     * 修改工种关联关系
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:edit')")
    @Log(title = "工种关联关系", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTypeRelation effiTypeRelation)
    {
        return toAjax(effiTypeRelationService.updateEffiTypeRelation(effiTypeRelation));
    }

    /**
     * 删除工种关联关系
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:remove')")
    @Log(title = "工种关联关系", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiTypeRelationService.deleteEffiTypeRelationByIds(ids));
    }

    /**
     * 批量绑定工种到指定关联对象
     * 
     * @param relationType 关联类型（task/work/project）
     * @param relationId 关联ID
     * @param typeIds 工种ID数组
     * @return 结果
     */
    @PreAuthorize("@ss.hasPermi('effi:type_relation:add')")
    @Log(title = "批量绑定工种", businessType = BusinessType.INSERT)
    @PostMapping("/batchBind")
    public AjaxResult batchBind(
            @RequestParam("relationType") String relationType,
            @RequestParam("relationId") Long relationId,
            @RequestParam("typeIds") Long[] typeIds)
    {
        return toAjax(effiTypeRelationService.batchBindTypes(relationType, relationId, typeIds));
    }

    /**
     * 查询某个工种的所有关联关系
     * 
     * @param typeId 工种ID
     * @return 关联关系列表
     */
    @GetMapping("/listByType/{typeId}")
    public AjaxResult listByType(@PathVariable Long typeId)
    {
        List<EffiTypeRelation> list = effiTypeRelationService.selectByTypeId(typeId);
        return success(list);
    }
}
