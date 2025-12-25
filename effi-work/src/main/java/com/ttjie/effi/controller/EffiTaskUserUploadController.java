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
import com.ttjie.effi.domain.EffiTaskUserUpload;
import com.ttjie.effi.service.IEffiTaskUserUploadService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 员工上传照片Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/taskUserUpload")
public class EffiTaskUserUploadController extends BaseController
{
    @Autowired
    protected IEffiTaskUserUploadService effiTaskUserUploadService;

    /**
     * 查询员工上传照片列表
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserUpload:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiTaskUserUpload effiTaskUserUpload)
    {
        startPage();
        List<EffiTaskUserUpload> list = effiTaskUserUploadService.selectEffiTaskUserUploadList(effiTaskUserUpload);
        return getDataTable(list);
    }

    /**
     * 导出员工上传照片列表
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserUpload:export')")
    @Log(title = "员工上传照片", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiTaskUserUpload effiTaskUserUpload)
    {
        List<EffiTaskUserUpload> list = effiTaskUserUploadService.selectEffiTaskUserUploadList(effiTaskUserUpload);
        ExcelUtil<EffiTaskUserUpload> util = new ExcelUtil<EffiTaskUserUpload>(EffiTaskUserUpload.class);
        util.exportExcel(response, list, "员工上传照片数据");
    }

    /**
     * 获取员工上传照片详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserUpload:query')")
    @GetMapping(value = "/{photoId}")
    public AjaxResult getInfo(@PathVariable("photoId") Long photoId)
    {
        return success(effiTaskUserUploadService.selectEffiTaskUserUploadByPhotoId(photoId));
    }

    /**
     * 新增员工上传照片
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserUpload:add')")
    @Log(title = "员工上传照片", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiTaskUserUpload effiTaskUserUpload)
    {
        return toAjax(effiTaskUserUploadService.insertEffiTaskUserUpload(effiTaskUserUpload));
    }

    /**
     * 修改员工上传照片
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserUpload:edit')")
    @Log(title = "员工上传照片", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiTaskUserUpload effiTaskUserUpload)
    {
        return toAjax(effiTaskUserUploadService.updateEffiTaskUserUpload(effiTaskUserUpload));
    }

    /**
     * 删除员工上传照片
     */
    @PreAuthorize("@ss.hasPermi('effi:taskUserUpload:remove')")
    @Log(title = "员工上传照片", businessType = BusinessType.DELETE)
	@DeleteMapping("/{photoIds}")
    public AjaxResult remove(@PathVariable Long[] photoIds)
    {
        return toAjax(effiTaskUserUploadService.deleteEffiTaskUserUploadByPhotoIds(photoIds));
    }
}
