package com.ttjie.effi.mapper;

import com.ttjie.effi.domain.EffiWorkRestConfig;
import java.util.List;

/**
 * 午休配置 Mapper
 */
public interface EffiWorkRestConfigMapper {

    List<EffiWorkRestConfig> selectList(EffiWorkRestConfig config);

    EffiWorkRestConfig selectById(Long id);

    /** 获取默认配置 */
    EffiWorkRestConfig selectDefault();

    int insert(EffiWorkRestConfig config);

    int update(EffiWorkRestConfig config);

    /** 将其他配置设为非默认 */
    int clearDefault();

    int deleteById(Long id);

    int deleteByIds(Long[] ids);
}
