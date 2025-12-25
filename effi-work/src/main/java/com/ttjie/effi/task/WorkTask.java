package com.ttjie.effi.task;

import com.ttjie.effi.domain.EffiWork;
import com.ttjie.effi.mapper.EffiWorkMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Component("workTask")
public class WorkTask {
    @Autowired
    private EffiWorkMapper workMapper;

    public void  CreateWork(){
        // 石景山捡垃圾13、14、15、16、17号地 工牌ID 3 工作ID-5
        String[] titles = {"13号地捡垃圾","14号地捡垃圾","15号地捡垃圾","16号地捡垃圾","17号地捡垃圾"};
        String[] spaces = {"0050a06786374cdb8ca9273cae81be2c","4749b075e4964cc68b6b4d498e66f5d4","821abb961c574f8fa20323f196d84934","2e46299b5c504681bf6ae9fd06038821","782e12c47bf040fb94a99e31c6e6d00d"};
        // 13-0050a06786374cdb8ca9273cae81be2c
        // 14-4749b075e4964cc68b6b4d498e66f5d4
        // 15-821abb961c574f8fa20323f196d84934
        // 16-2e46299b5c504681bf6ae9fd06038821
        // 17-782e12c47bf040fb94a99e31c6e6d00d
        List<EffiWork> workList = new ArrayList<>();
        for (int i = 0; i < titles.length; i++) {
            EffiWork work = new EffiWork();
            work.setTitle(titles[i]);
            work.setTypeId(i < 2 ? 3L : 5L);
            work.setDeviceId(i < 2 ? "2,6" : "3");
            work.setSpaceId(spaces[i]);
            work.setStartTime(new Date());
            work.setEndTime(new Date(System.currentTimeMillis() + 24 * 60 * 59 * 1000));
            work.setCreateTime(new Date());
            work.setRemark(titles[i]);
            workList.add(work);
        }

        workMapper.batchInsert(workList);
    }
}
