package com.ttjie.effi.controller;

import com.ttjie.common.core.controller.BaseController;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.page.TableDataInfo;
import com.ttjie.effi.domain.EffiWorkRestConfig;
import com.ttjie.effi.service.IEffiWorkRestConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 午休配置 Controller
 *
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/restConfig")
public class EffiWorkRestConfigController extends BaseController {

    @Autowired
    private IEffiWorkRestConfigService restConfigService;

    /** 查询列表 */
    @PreAuthorize("@ss.hasPermi('effi:restConfig:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiWorkRestConfig config) {
        startPage();
        List<EffiWorkRestConfig> list = restConfigService.selectList(config);
        return getDataTable(list);
    }

    /** 获取详情 */
    @PreAuthorize("@ss.hasPermi('effi:restConfig:list')")
    @GetMapping("/{id}")
    public AjaxResult getInfo(@PathVariable Long id) {
        return success(restConfigService.selectById(id));
    }

    /** 获取默认配置 */
    @GetMapping("/default")
    public AjaxResult getDefault() {
        return success(restConfigService.selectDefault());
    }

    /** 新增 */
    @PreAuthorize("@ss.hasPermi('effi:restConfig:add')")
    @PostMapping
    public AjaxResult add(@RequestBody EffiWorkRestConfig config) {
        return toAjax(restConfigService.insert(config));
    }

    /** 修改 */
    @PreAuthorize("@ss.hasPermi('effi:restConfig:edit')")
    @PutMapping
    public AjaxResult edit(@RequestBody EffiWorkRestConfig config) {
        return toAjax(restConfigService.update(config));
    }

    /** 删除 */
    @PreAuthorize("@ss.hasPermi('effi:restConfig:remove')")
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(restConfigService.deleteByIds(ids));
    }
}
