package com.ttjie.effi.service.impl;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import com.ttjie.common.utils.DateUtils;
import com.ttjie.common.utils.spring.SpringUtils;
import com.ttjie.effi.domain.EffiSpace;
import com.ttjie.effi.domain.EffiTqDevices;
import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.mapper.EffiSpaceMapper;
import com.ttjie.effi.mapper.EffiTqDevicesMapper;
import com.ttjie.effi.mapper.EffiWorkMapper;
import com.ttjie.effi.service.IEffiWorkService;

import com.ttjie.effi.task.UpdateWorkTaskJob;
import com.ttjie.quartz.domain.SysJob;
import com.ttjie.quartz.service.ISysJobService;
import org.quartz.*;
import org.springframework.beans.factory.annotation.Autowired;

/**
 * 工作内容（员工/工种/围栏）Service业务层处理
 *
 * @author ttjie
 */
/**
 *
 */
public class EffiWorkServiceImpl implements IEffiWorkService
{
    private static final int WORK_TIME = 8;

    @Autowired
    protected EffiWorkMapper effiWorkMapper;

    @Autowired
    protected EffiTqDevicesMapper effiTqDevicesMapper;

    @Autowired
    protected EffiSpaceMapper spaceMapper;

    private ISysJobService jobService;

    /**
     * 查询工作内容（员工/工种/围栏）
     *
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 工作内容（员工/工种/围栏）
     */
    @Override
    public EffiWork selectEffiWorkById(Long id)
    {
        return effiWorkMapper.selectEffiWorkById(id);
    }

    /**
     * 查询工作内容（员工/工种/围栏）列表
     *
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 工作内容（员工/工种/围栏）
     */
    @Override
    public List<EffiWork> selectEffiWorkList(EffiWork effiWork)
    {
        List<EffiWork> workList = effiWorkMapper.selectEffiWorkList(effiWork);
        workList.forEach(work->{
            String[] split = work.getDeviceId().split("\\,");
            BigDecimal fenceArea = new BigDecimal(String.valueOf(work.getFenceArea())); // 围栏面积
            BigDecimal workerNum = new BigDecimal(String.valueOf(split.length)); // 员工数
            BigDecimal workTime = new BigDecimal(String.valueOf(WORK_TIME)); // 每日工作时间
            BigDecimal workEffic = new BigDecimal(String.valueOf(work.getEffic())); // 工种效率
            List<EffiTqDevices> devicesList = effiTqDevicesMapper.selectListByIds(work.getDeviceId());
            System.out.println("devicesList=>"+devicesList.size());
            work.setDeviceList(devicesList); // 查询设备列表
            if(work.getSpaceId().split(",").length > 1){
                List<EffiSpace> spaceList = spaceMapper.selectListByIds(work.getSpaceId());
                work.setSpaceList(spaceList);
            }
            work.setProjectedTime(fenceArea.divide(workerNum.multiply(workTime).multiply(workEffic), 0,RoundingMode.HALF_UP));
        });
        return workList;
    }

    /**
     * 新增工作内容（员工/工种/围栏）
     *
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 结果
     */
    @Override
    public int insertEffiWork(EffiWork effiWork)
    {
        effiWork.setCreateTime(DateUtils.getNowDate());
        int count  = effiWorkMapper.insertEffiWork(effiWork);
        EffiWork work = effiWorkMapper.queryLastWork();
        // 创建定时任务
        createScheduleJob(work.getId(),effiWork.getEndTime());
        return count;
    }

    public void createScheduleJob(Long workId, Date endTime) {
        try {
            Scheduler scheduler = SpringUtils.getBean(Scheduler.class);
            JobDetail jobDetail = JobBuilder.newJob(UpdateWorkTaskJob.class)
                    .withIdentity("job_work_" + workId, "group_work_task")
                    .build();
            jobDetail.getJobDataMap().put("workId", workId);

            CronScheduleBuilder cronScheduleBuilder = CronScheduleBuilder.cronSchedule(getCronExpression(endTime));
            CronTrigger cronTrigger = TriggerBuilder.newTrigger()
                    .withIdentity("trigger_work_" + workId, "group_work_task")
                    .withSchedule(cronScheduleBuilder)
                    .build();

            scheduler.scheduleJob(jobDetail, cronTrigger);
            if (!scheduler.isShutdown()) {
                scheduler.start();
            }
            // 记录定时任务到系统任务表
            SysJob sysJob = new SysJob();
            sysJob.setJobName("job_work_" + workId);
            sysJob.setJobGroup("group_work_task");
            sysJob.setInvokeTarget("ttjTask.finshWork");
            sysJob.setCronExpression(getCronExpression(endTime));
            sysJob.setStatus("0");// 正常
            sysJob.setConcurrent("0");// 不允许并发执行
            jobService.insertJob(sysJob);
        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    private String getCronExpression(Date endTime) {
        SimpleDateFormat sdf = new SimpleDateFormat("59 59 23 dd MM * ?");
        return sdf.format(endTime);
    }

    /**
     * 修改工作内容（员工/工种/围栏）
     *
     * @param effiWork 工作内容（员工/工种/围栏）
     * @return 结果
     */
    @Override
    public int updateEffiWork(EffiWork effiWork)
    {
        effiWork.setUpdateTime(DateUtils.getNowDate());
        return effiWorkMapper.updateEffiWork(effiWork);
    }

    /**
     * 批量删除工作内容（员工/工种/围栏）
     *
     * @param ids 需要删除的工作内容（员工/工种/围栏）主键
     * @return 结果
     */
    @Override
    public int deleteEffiWorkByIds(Long[] ids)
    {
        return effiWorkMapper.deleteEffiWorkByIds(ids);
    }

    /**
     * 删除工作内容（员工/工种/围栏）信息
     *
     * @param id 工作内容（员工/工种/围栏）主键
     * @return 结果
     */
    @Override
    public int deleteEffiWorkById(Long id)
    {
        return effiWorkMapper.deleteEffiWorkById(id);
    }


    /**
     * 获取字典
     * @param table 表名
     * @return
     */
    public java.util.List<java.util.Map<String, Object>> fetchDict(String table, Object ...args) {
        if(table.equals("effi_type")) {
            return effiWorkMapper.fetcheffi_typeDict();
        }
        else if(table.equals("effi_tq_devices")) {
            return effiWorkMapper.fetcheffi_tq_devicesDict();
        }
        else if(table.equals("effi_tq_fence")) {
            return effiWorkMapper.fetcheffi_tq_fenceDict();
        }
        else if(table.equals("effi_space")) {
            return effiWorkMapper.fetcheffi_tq_spaceDict();
        }
        return null;
    }

}
