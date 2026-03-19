package com.ttjie.effi.service.impl;

import com.ttjie.common.utils.DateUtils;
import com.ttjie.effi.domain.EffiWorkRestConfig;
import com.ttjie.effi.mapper.EffiWorkRestConfigMapper;
import com.ttjie.effi.service.IEffiWorkRestConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 午休配置 Service 实现
 */
@Service
public class EffiWorkRestConfigServiceImpl implements IEffiWorkRestConfigService {

    @Autowired
    private EffiWorkRestConfigMapper restConfigMapper;

    @Override
    public List<EffiWorkRestConfig> selectList(EffiWorkRestConfig config) {
        return restConfigMapper.selectList(config);
    }

    @Override
    public EffiWorkRestConfig selectById(Long id) {
        return restConfigMapper.selectById(id);
    }

    @Override
    public EffiWorkRestConfig selectDefault() {
        return restConfigMapper.selectDefault();
    }

    @Override
    @Transactional
    public int insert(EffiWorkRestConfig config) {
        config.setCreateTime(DateUtils.getNowDate());
        // 若设置为默认，先清除其他默认
        if ("1".equals(config.getIsDefault())) {
            restConfigMapper.clearDefault();
        }
        return restConfigMapper.insert(config);
    }

    @Override
    @Transactional
    public int update(EffiWorkRestConfig config) {
        config.setUpdateTime(DateUtils.getNowDate());
        // 若设置为默认，先清除其他默认
        if ("1".equals(config.getIsDefault())) {
            restConfigMapper.clearDefault();
        }
        return restConfigMapper.update(config);
    }

    @Override
    public int deleteByIds(Long[] ids) {
        int count = 0;
        for (Long id : ids) {
            count += restConfigMapper.deleteById(id);
        }
        return count;
    }
}
