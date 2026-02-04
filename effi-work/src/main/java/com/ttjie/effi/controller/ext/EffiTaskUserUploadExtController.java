package com.ttjie.effi.controller.ext;

import com.ttjie.common.config.TtjieConfig;
import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.domain.model.LoginUser;
import com.ttjie.common.utils.file.FileUploadUtils;
import com.ttjie.common.utils.file.MimeTypeUtils;
import com.ttjie.effi.service.IEffiTaskUserService;
import com.ttjie.effi.service.IEffiTaskUserUploadService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ttjie.effi.controller.EffiTaskUserUploadController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * 员工上传照片Controller
 * 
 * @author ttjie
 */
@RestController
@RequestMapping("/effi/taskUserUpload")
public class EffiTaskUserUploadExtController extends EffiTaskUserUploadController {

    @Autowired
    protected IEffiTaskUserUploadService taskUserUploadService;
    /**
     * 照片上传
     */
//    @PostMapping("/photos")
//    public AjaxResult uploadPhotos(@RequestParam("files") MultipartFile[] files) {
//        List<String> uploadedFiles = new ArrayList<>();
//        for (MultipartFile file : files) {
//            if (!file.isEmpty()) {
//                try {
//                    // 假设上传到项目根目录下的upload目录
//                    String uploadPath = System.getProperty("user.dir") + File.separator + "upload";
//                    File uploadDir = new File(uploadPath);
//                    if (!uploadDir.exists()) {
//                        uploadDir.mkdir();
//                    }
//                    File dest = new File(uploadDir + File.separator + file.getOriginalFilename());
//                    file.transferTo(dest);
//                    uploadedFiles.add(dest.getAbsolutePath());
//                } catch (IOException e) {
//                    return AjaxResult.error("上传失败");
//                }
//            }
//        }
//        Sys sys = serverService.getSys();
//        return AjaxResult.success("上传成功，文件路径: " + String.join(", ", uploadedFiles), sys);
//    }

//    @PostMapping("/taskfiles")
//    public AjaxResult avatar(@RequestParam("files") MultipartFile file) throws Exception
//    {
//        if (!file.isEmpty())
//        {
//            LoginUser loginUser = getLoginUser();
//            String avatar = FileUploadUtils.upload(TtjieConfig.getAvatarPath(), file, MimeTypeUtils.IMAGE_EXTENSION);
//            if (taskUserUploadService.updateTaskFile(jobId,userId,avatar))
//            {
//                AjaxResult ajax = AjaxResult.success();
//                ajax.put("imgUrl", avatar);
//                // 更新缓存用户头像
//                loginUser.getUser().setAvatar(avatar);
//                tokenService.setLoginUser(loginUser);
//                return ajax;
//            }
//        }
//        return error("上传图片异常，请联系管理员");
//    }
}
