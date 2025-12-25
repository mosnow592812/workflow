package com.ttjie.effi.task;

import com.ttjie.common.core.text.Convert;
import com.ttjie.effi.mapper.EffiWorkMapper;
import org.quartz.Job;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;

public class UpdateWorkTaskJob implements Job {
    @Autowired
    private EffiWorkMapper workMapper;

    @Override
    public void execute(JobExecutionContext context) throws JobExecutionException {
        Long workId = Convert.toLong(context.getMergedJobDataMap().get("id"));
        workMapper.updateWorkToFinshed(workId);
    }
}
