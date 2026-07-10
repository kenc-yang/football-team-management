package com.ruoyi.framework.web.service;

import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.common.exception.user.UserNotExistsException;
import com.ruoyi.system.service.ISysConfigService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.test.context.ActiveProfiles;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.when;

/**
 * 用户登录方法 login 基本路径覆盖测试
 *
 * 对应报告用例：Test-W-005 ~ Test-W-009
 *
 * 说明：
 * 1. 通过 @MockBean 替换 ISysConfigService 关闭验证码，避免依赖 Redis 验证码
 * 2. Test-W-005/W-006 直接测试 loginPreCheck 公开方法
 * 3. Test-W-007/W-008/W-009 走完整 login() 流程，验证 BCrypt 密码校验与 JWT Token 生成
 */
@SpringBootTest
@ActiveProfiles("druid")
public class SysLoginServiceTest
{
    @Autowired
    private SysLoginService sysLoginService;

    /** 替换配置服务，关闭验证码，黑名单IP置空 */
    @MockBean
    private ISysConfigService configService;

    /**
     * Test-W-005 用户名为空
     * 路径：username 为空 → loginPreCheck 抛 UserNotExistsException
     */
    @Test
    public void testLoginPreCheck_UsernameEmpty()
    {
        when(configService.selectCaptchaEnabled()).thenReturn(false);
        when(configService.selectConfigByKey("sys.login.blackIPList")).thenReturn("");
        assertThrows(UserNotExistsException.class,
                () -> sysLoginService.loginPreCheck("", "admin123"));
    }

    /**
     * Test-W-006 密码为空
     * 路径：password 为空 → loginPreCheck 抛 UserNotExistsException
     */
    @Test
    public void testLoginPreCheck_PasswordEmpty()
    {
        when(configService.selectCaptchaEnabled()).thenReturn(false);
        when(configService.selectConfigByKey("sys.login.blackIPList")).thenReturn("");
        assertThrows(UserNotExistsException.class,
                () -> sysLoginService.loginPreCheck("admin", ""));
    }

    /**
     * Test-W-007 用户不存在
     * 路径：username 不存在 → AuthenticationManager 抛异常 → 转为 ServiceException
     */
    @Test
    public void testLogin_UserNotExists()
    {
        when(configService.selectCaptchaEnabled()).thenReturn(false);
        when(configService.selectConfigByKey("sys.login.blackIPList")).thenReturn("");
        assertThrows(ServiceException.class,
                () -> sysLoginService.login("not_exist_user_xyz", "admin123", null, null));
    }

    /**
     * Test-W-008 密码错误
     * 路径：SysPasswordService.validate() 检测密码不匹配 → 抛 UserPasswordNotMatchException
     * → 被 DaoAuthenticationProvider 包装为 InternalAuthenticationServiceException
     * → SysLoginService catch 块走 else 分支抛 ServiceException
     */
    @Test
    public void testLogin_PasswordWrong()
    {
        when(configService.selectCaptchaEnabled()).thenReturn(false);
        when(configService.selectConfigByKey("sys.login.blackIPList")).thenReturn("");
        assertThrows(ServiceException.class,
                () -> sysLoginService.login("admin", "wrong_password_xyz", null, null));
    }

    /**
     * Test-W-009 登录成功
     * 路径：用户名密码正确 → BCrypt 校验通过 → 生成 JWT Token
     */
    @Test
    public void testLogin_Success()
    {
        when(configService.selectCaptchaEnabled()).thenReturn(false);
        when(configService.selectConfigByKey("sys.login.blackIPList")).thenReturn("");
        String token = assertDoesNotThrow(
                () -> sysLoginService.login("admin", "admin123", null, null));
        assertNotNull(token, "登录成功后返回的 Token 不应为空");
        assertFalse(token.isEmpty(), "Token 字符串不应为空字符串");
    }
}
