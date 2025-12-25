package com.ttjie.effi.service;

import java.util.List;
import com.ttjie.effi.domain.EffiTaskUserUpload;

/**
 * 员工上传照片Service接口
 * 
 * @author ttjie
 */
public interface IEffiTaskUserUploadService 
{
    /**
     * 查询员工上传照片
     * 
     * @param photoId 员工上传照片主键
     * @return 员工上传照片
     */
    public EffiTaskUserUpload selectEffiTaskUserUploadByPhotoId(Long photoId);

    /**
     * 查询员工上传照片列表
     * 
     * @param effiTaskUserUpload 员工上传照片
     * @return 员工上传照片集合
     */
    public List<EffiTaskUserUpload> selectEffiTaskUserUploadList(EffiTaskUserUpload effiTaskUserUpload);

    /**
     * 新增员工上传照片
     * 
     * @param effiTaskUserUpload 员工上传照片
     * @return 结果
     */
    public int insertEffiTaskUserUpload(EffiTaskUserUpload effiTaskUserUpload);

    /**
     * 修改员工上传照片
     * 
     * @param effiTaskUserUpload 员工上传照片
     * @return 结果
     */
    public int updateEffiTaskUserUpload(EffiTaskUserUpload effiTaskUserUpload);

    /**
     * 批量删除员工上传照片
     * 
     * @param photoIds 需要删除的员工上传照片主键集合
     * @return 结果
     */
    public int deleteEffiTaskUserUploadByPhotoIds(Long[] photoIds);

    /**
     * 删除员工上传照片信息
     * 
     * @param photoId 员工上传照片主键
     * @return 结果
     */
    public int deleteEffiTaskUserUploadByPhotoId(Long photoId);



}
