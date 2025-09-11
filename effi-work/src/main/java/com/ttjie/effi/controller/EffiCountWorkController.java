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
import com.ttjie.effi.domain.EffiCountWork;
import com.ttjie.effi.service.IEffiCountWorkService;
import com.ttjie.common.utils.poi.ExcelUtil;
import com.ttjie.common.core.page.TableDataInfo;

/**
 * 工作角度Controller
 * 
 * @author ttjie
 */
@RequestMapping("/effi/count_work")
public class EffiCountWorkController extends BaseController
{
    @Autowired
    protected IEffiCountWorkService effiCountWorkService;

    /**
     * 查询工作角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:list')")
    @GetMapping("/list")
    public TableDataInfo list(EffiCountWork effiCountWork)
    {
        startPage();
        List<EffiCountWork> list = effiCountWorkService.selectEffiCountWorkList(effiCountWork);
        return getDataTable(list);
    }

    /**
     * 导出工作角度列表
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:export')")
    @Log(title = "工作角度", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EffiCountWork effiCountWork)
    {
        List<EffiCountWork> list = effiCountWorkService.selectEffiCountWorkList(effiCountWork);
        ExcelUtil<EffiCountWork> util = new ExcelUtil<EffiCountWork>(EffiCountWork.class);
        util.exportExcel(response, list, "工作角度数据");
    }

    /**
     * 获取工作角度详细信息
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(effiCountWorkService.selectEffiCountWorkById(id));
    }

    /**
     * 新增工作角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:add')")
    @Log(title = "工作角度", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EffiCountWork effiCountWork)
    {
        return toAjax(effiCountWorkService.insertEffiCountWork(effiCountWork));
    }

    /**
     * 修改工作角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:edit')")
    @Log(title = "工作角度", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EffiCountWork effiCountWork)
    {
        return toAjax(effiCountWorkService.updateEffiCountWork(effiCountWork));
    }

    /**
     * 删除工作角度
     */
    @PreAuthorize("@ss.hasPermi('effi:count_work:remove')")
    @Log(title = "工作角度", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(effiCountWorkService.deleteEffiCountWorkByIds(ids));
    }
}
