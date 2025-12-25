package com.ttjie.effi.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ttjie.effi.mapper.EffiTaskUserUploadMapper;
import com.ttjie.effi.domain.EffiTaskUserUpload;
import com.ttjie.effi.service.IEffiTaskUserUploadService;

/**
 * 员工上传照片Service业务层处理
 * 
 * @author ttjie
 */
public class EffiTaskUserUploadServiceImpl implements IEffiTaskUserUploadService
{
    @Autowired
    protected EffiTaskUserUploadMapper effiTaskUserUploadMapper;

    /**
     * 查询员工上传照片
     * 
     * @param photoId 员工上传照片主键
     * @return 员工上传照片
     */
    @Override
    public EffiTaskUserUpload selectEffiTaskUserUploadByPhotoId(Long photoId)
    {
        return effiTaskUserUploadMapper.selectEffiTaskUserUploadByPhotoId(photoId);
    }

    /**
     * 查询员工上传照片列表
     * 
     * @param effiTaskUserUpload 员工上传照片
     * @return 员工上传照片
     */
    @Override
    public List<EffiTaskUserUpload> selectEffiTaskUserUploadList(EffiTaskUserUpload effiTaskUserUpload)
    {
        return effiTaskUserUploadMapper.selectEffiTaskUserUploadList(effiTaskUserUpload);
    }

    /**
     * 新增员工上传照片
     * 
     * @param effiTaskUserUpload 员工上传照片
     * @return 结果
     */
    @Override
    public int insertEffiTaskUserUpload(EffiTaskUserUpload effiTaskUserUpload)
    {
        return effiTaskUserUploadMapper.insertEffiTaskUserUpload(effiTaskUserUpload);
    }

    /**
     * 修改员工上传照片
     * 
     * @param effiTaskUserUpload 员工上传照片
     * @return 结果
     */
    @Override
    public int updateEffiTaskUserUpload(EffiTaskUserUpload effiTaskUserUpload)
    {
        return effiTaskUserUploadMapper.updateEffiTaskUserUpload(effiTaskUserUpload);
    }

    /**
     * 批量删除员工上传照片
     * 
     * @param photoIds 需要删除的员工上传照片主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskUserUploadByPhotoIds(Long[] photoIds)
    {
        return effiTaskUserUploadMapper.deleteEffiTaskUserUploadByPhotoIds(photoIds);
    }

    /**
     * 删除员工上传照片信息
     * 
     * @param photoId 员工上传照片主键
     * @return 结果
     */
    @Override
    public int deleteEffiTaskUserUploadByPhotoId(Long photoId)
    {
        return effiTaskUserUploadMapper.deleteEffiTaskUserUploadByPhotoId(photoId);
    }



}
