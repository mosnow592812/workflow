package com.ttjie.effi.controller;

import com.ttjie.common.core.domain.AjaxResult;
import com.ttjie.common.core.domain.entity.SysRole;
import com.ttjie.common.core.domain.entity.SysUser;
import com.ttjie.common.utils.StringUtils;
import com.ttjie.system.mapper.SysUserMapper;
import com.ttjie.system.service.ISysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

import java.util.stream.Collectors;

/**
 * 未完待续
 * 微信绑定用户
 */
@RestController
public class WechatBindController {

    private static final String APPID = "wx575c98eb48b826e0";

    private static final String SECRET = "33e67098dc28809de92e6a283c372741";

    @Autowired
    private ISysUserService userService;



    public AjaxResult generateBindToken(@PathVariable Long userId){
        userService.checkUserDataScope(userId);
        AjaxResult ajax = AjaxResult.success();
        if (StringUtils.isNotNull(userId))
        {
            SysUser sysUser = userService.selectUserById(userId);
            ajax.put(AjaxResult.DATA_TAG, sysUser);
        }
        return ajax;
    }
}
