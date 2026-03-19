package com.ttjie.effi.controller.ext;

import com.ttjie.common.annotation.Log;
import com.ttjie.common.config.TtjieConfig;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.domain.model.LoginUser;
import com.ttjie.common.enums.BusinessType;
import com.ttjie.common.utils.file.FileUploadUtils;
import com.ttjie.common.utils.file.MimeTypeUtils;
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.service.IEffiTaskUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import com.ttjie.effi.controller.EffiTaskUserController;
import org.springframework.web.multipart.MultipartFile;

/**
 * 任务绑定员工Controller
 *
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/taskUserJob")
public class EffiTaskUserExtController extends EffiTaskUserController {
    @Autowired
    protected IEffiTaskUserService effiTaskUserService;

    /**
     * 验收子任务
     * @param taskUser
     * @return
     */
    @PreAuthorize("@ss.hasPermi('effi:task:edit')")
    @PostMapping("/review")
    public AjaxResult updateTaskUser(@RequestBody EffiTaskUser taskUser)
    {
        return toAjax(effiTaskUserService.updateTaskUser(taskUser));
    }

}
