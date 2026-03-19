package com.ttjie.effi.service;

import com.ttjie.effi.domain.EffiWorkRestConfig;
import java.util.List;

/**
 * 午休配置 Service 接口
 */
public interface IEffiWorkRestConfigService {

    List<EffiWorkRestConfig> selectList(EffiWorkRestConfig config);

    EffiWorkRestConfig selectById(Long id);

    EffiWorkRestConfig selectDefault();

    int insert(EffiWorkRestConfig config);

    int update(EffiWorkRestConfig config);

    int deleteByIds(Long[] ids);
}
