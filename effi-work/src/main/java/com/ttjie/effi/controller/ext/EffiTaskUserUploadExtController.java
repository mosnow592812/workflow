package com.ttjie.effi.controller.ext;

import com.ttjie.common.config.TtjieConfig;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.domain.model.LoginUser;
import com.ttjie.common.utils.StringUtils;
import com.ttjie.common.utils.file.FileUploadUtils;
import com.ttjie.common.utils.file.FileUtils;
import com.ttjie.common.utils.file.MimeTypeUtils;
import com.ttjie.effi.domain.EffiTaskUser;
import com.ttjie.effi.domain.EffiTaskUserUpload;
import com.ttjie.effi.service.IEffiTaskUserService;
import com.ttjie.effi.service.IEffiTaskUserUploadService;
import com.ttjie.framework.config.ServerConfig;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ttjie.effi.controller.EffiTaskUserUploadController;
import org.springframework.web.multipart.MultipartFile;

/**
 * 员工上传照片Controller（扩展：支持工作照片上传）
 *
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/taskUserUpload")
public class EffiTaskUserUploadExtController extends EffiTaskUserUploadController {

    @Autowired
    protected IEffiTaskUserUploadService taskUserUploadService;

    @Autowired
    private IEffiTaskUserService effiTaskUserService;

    @Autowired
    private ServerConfig serverConfig;

    /**
     * 工作照片上传（单张，与 uni-app 批量上传逐张调用一致）
     * 请求：multipart/form-data，字段 file=图片文件，可选 jobId、userId 用于关联任务
     *
     * @param file   图片文件（name 须为 file，与 uni.uploadFile 默认一致）
     * @param jobId  工作ID，可选，传入则写入 effi_task_user_upload
     * @param userId 员工ID，可选，未传则使用当前登录用户
     */
    @PostMapping("/photo")
    public AjaxResult uploadPhoto(
            @RequestParam("file") MultipartFile file,
            @RequestParam(value = "jobId", required = false) String jobId,
            @RequestParam(value = "userId", required = false) Long userId) {
        try {
            if (file == null || file.isEmpty()) {
                return error("请选择要上传的图片");
            }
            String filePath = TtjieConfig.getUploadPath();
            String fileName = FileUploadUtils.upload(filePath, file, MimeTypeUtils.IMAGE_EXTENSION);
            String url = serverConfig.getUrl() + fileName;

            if (StringUtils.isNotEmpty(jobId)) {
                Long uid = userId;
                if (uid == null) {
                    LoginUser loginUser = getLoginUser();
                    if (loginUser != null && loginUser.getUser() != null) {
                        uid = loginUser.getUserId();
                    }
                }
                if (uid != null) {
                    EffiTaskUserUpload upload = new EffiTaskUserUpload();
                    upload.setJobId(jobId);
                    upload.setUserId(uid);
                    upload.setPhotoPath(fileName);
                    taskUserUploadService.insertEffiTaskUserUpload(upload);
                }
            }

            AjaxResult ajax = AjaxResult.success();
            ajax.put("url", url);
            ajax.put("fileName", fileName);
            ajax.put("newFileName", FileUtils.getName(fileName));
            ajax.put("originalFilename", file.getOriginalFilename());
            return ajax;
        } catch (Exception e) {
            return error("上传图片异常：" + (e.getMessage() != null ? e.getMessage() : "请联系管理员"));
        }
    }

    /**
     * 提交工作照片完成：将 effi_task_user 对应记录的 status 更新为 3（待巡检）
     * 请求：PUT /effi/taskUserUpload/submit，Body: { jobId, userId }
     */
    @PutMapping("/submit")
    public AjaxResult submitPhotos(@RequestBody EffiTaskUser taskUser) {
        if (StringUtils.isEmpty(taskUser.getJobId())) {
            return error("jobId 不能为空");
        }
        Long uid = taskUser.getUserId();
        if (uid == null) {
            LoginUser loginUser = getLoginUser();
            if (loginUser != null) {
                uid = loginUser.getUserId();
                taskUser.setUserId(uid);
            }
        }
        taskUser.setStatus(3);
        int rows = effiTaskUserService.updateEffiTaskUser(taskUser);
        return toAjax(rows);
    }
}
