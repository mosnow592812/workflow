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
    /**
     * 工作照片上传（单张）
     * 新增 uploadRound 参数：1=第一次上传（处理前），2=第二次上传（处理后）
     */
    @PostMapping("/photo")
    public AjaxResult uploadPhoto(
            @RequestParam("file") MultipartFile file,
            @RequestParam(value = "jobId", required = false) String jobId,
            @RequestParam(value = "userId", required = false) Long userId,
            @RequestParam(value = "uploadRound", required = false, defaultValue = "1") Integer uploadRound) {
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
                    upload.setUploadRound(uploadRound != null ? uploadRound : 1);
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
     * 提交工作照片完成：
     * round=1（第一次上传）→ status 改为 4（进行中）
     * round=2（第二次上传）→ status 改为 3（待巡检）
     * 请求：PUT /effi/taskUserUpload/submit，Body: { jobId, userId, uploadRound }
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
        // 通过 remark 字段临时传 uploadRound（避免改 EffiTaskUser），或直接用 status 判断
        // 这里用 uploadRound 字段：需要在请求 body 中传 uploadRound
        // 由于 EffiTaskUser 没有 uploadRound 字段，通过 remark 传（前端约定 remark="1" 或 "2"）
        int round = 1;
        if (taskUser.getRemark() != null) {
            try { round = Integer.parseInt(taskUser.getRemark()); } catch (Exception ignored) {}
        }
        taskUser.setStatus(round >= 2 ? 3 : 4);
        taskUser.setRemark(null);
        int rows = effiTaskUserService.updateEffiTaskUser(taskUser);
        return toAjax(rows);
    }

    /**
     * 查询指定任务员工的照片列表（按 upload_round 分组）
     * GET /effi/taskUserUpload/photos?jobId=xxx&userId=xxx
     */
    @GetMapping("/photos")
    public AjaxResult getPhotos(
            @RequestParam("jobId") String jobId,
            @RequestParam(value = "userId", required = false) Long userId) {
        if (StringUtils.isEmpty(jobId)) {
            return error("jobId 不能为空");
        }
        EffiTaskUserUpload query = new EffiTaskUserUpload();
        query.setJobId(jobId);
        if (userId != null) {
            query.setUserId(userId);
        }
        java.util.List<EffiTaskUserUpload> list = taskUserUploadService.selectEffiTaskUserUploadList(query);
        // 分组：round1（处理前）、round2（处理后）
        java.util.List<EffiTaskUserUpload> round1 = new java.util.ArrayList<>();
        java.util.List<EffiTaskUserUpload> round2 = new java.util.ArrayList<>();
        for (EffiTaskUserUpload item : list) {
            if (item.getUploadRound() == null || item.getUploadRound() == 1) {
                round1.add(item);
            } else {
                round2.add(item);
            }
        }
        AjaxResult ajax = AjaxResult.success();
        ajax.put("round1", round1);
        ajax.put("round2", round2);
        return ajax;
    }
}
