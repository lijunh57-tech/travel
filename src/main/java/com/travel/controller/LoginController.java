package com.travel.controller;

import com.travel.common.ApiResult;
import com.travel.entity.SysUser;
import com.travel.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private SysUserService sysUserService;

    /**
     * 登录页面
     */
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    /**
     * 注册页面
     */
    @GetMapping("/register")
    public String registerPage() {
        return "user/register";
    }

    /**
     * 处理登录 - 表单提交方式（保持向后兼容）
     */
    @PostMapping("/login")
    public String loginForm(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam Integer type,
            Model model,
            HttpSession session) {

        // 基本验证
        if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            model.addAttribute("msg", "用户名和密码不能为空");
            return "login";
        }

        // 查询用户
        SysUser user = sysUserService.queryUserInfoByNameAndPassword(username, password);
        if (user == null) {
            model.addAttribute("msg", "用户名或密码错误");
            return "login";
        }

        // 验证用户类型
        if (!user.getUserRole().equals(type)) {
            model.addAttribute("msg", "用户类型不匹配");
            return "login";
        }

        // 登录成功
        session.setAttribute("loginUser", user);
        session.setAttribute("username", user.getUsername());
        session.setAttribute("userId", user.getUserId());

        // 根据用户类型跳转到不同的首页
        if (type == 1) {
            return "redirect:/admin/index";
        } else {
            return "redirect:/visitor/index";
        }
    }

    /**
     * API登录接口（返回JSON）
     */
    @PostMapping("/api/login")
    @ResponseBody
    public ApiResult loginApi(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam Integer type,
            HttpSession session) {

        try {
            // 参数验证
            if (username == null || username.trim().isEmpty()) {
                return ApiResult.badRequest("用户名不能为空");
            }
            if (password == null || password.trim().isEmpty()) {
                return ApiResult.badRequest("密码不能为空");
            }

            SysUser user = sysUserService.queryUserInfoByNameAndPassword(username, password);
            if (user == null) {
                return ApiResult.error("用户名或密码错误");
            }

            if (!user.getUserRole().equals(type)) {
                return ApiResult.error("用户类型不匹配");
            }

            // 登录成功
            session.setAttribute("loginUser", user);
            session.setAttribute("username", user.getUsername());
            session.setAttribute("userId", user.getUserId());

            return ApiResult.success("登录成功", user);
        } catch (Exception e) {
            return ApiResult.error("登录失败: " + e.getMessage());
        }
    }

    /**
     * 处理注册请求（返回JSON）
     */
    @PostMapping("/register")
    @ResponseBody
    public ApiResult register(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            @RequestParam(required = false) String realName,
            @RequestParam(required = false) String phone,
            @RequestParam Integer userRole) {

        try {
            // 1. 参数验证
            if (username == null || username.trim().isEmpty()) {
                return ApiResult.badRequest("用户名不能为空");
            }
            if (username.length() < 3 || username.length() > 20) {
                return ApiResult.badRequest("用户名长度应在3-20个字符之间");
            }
            if (password == null || password.trim().isEmpty()) {
                return ApiResult.badRequest("密码不能为空");
            }
            if (password.length() < 6) {
                return ApiResult.badRequest("密码长度不能少于6位");
            }
            if (!password.equals(confirmPassword)) {
                return ApiResult.badRequest("两次输入的密码不一致");
            }

            // 验证手机号格式（如果有填写）
            if (phone != null && !phone.trim().isEmpty()) {
                String phoneRegex = "^1[3-9]\\d{9}$";
                if (!phone.matches(phoneRegex)) {
                    return ApiResult.badRequest("请输入正确的手机号码");
                }
            }

            // 验证用户类型（确保只能注册为游客，如果业务需要可放开限制）
            if (userRole == null) {
                return ApiResult.badRequest("请选择用户类型");
            }
            // 可选：限制只能注册为游客（0），防止用户直接注册为管理员
            // if (userRole != 0) {
            //     return ApiResult.badRequest("只能注册为游客用户");
            // }

            // 2. 检查用户名是否已存在
            SysUser existingUser = sysUserService.queryByUsername(username);
            if (existingUser != null) {
                return ApiResult.error("用户名已存在");
            }

            // 3. 创建新用户（密码MD5加密）
            SysUser newUser = new SysUser();
            newUser.setUsername(username);
            newUser.setPassword(password);
            newUser.setRealName(realName);
            newUser.setPhone(phone);
            newUser.setUserRole(userRole);

            // 4. 保存到数据库
            boolean success = sysUserService.addUser(newUser);

            if (success) {
                return ApiResult.success("注册成功", null);
            } else {
                return ApiResult.error("注册失败，请稍后重试");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return ApiResult.error("注册失败: " + e.getMessage());
        }
    }

    /**
     * 获取当前用户信息
     */
    @GetMapping("/api/currentUser")
    @ResponseBody
    public ApiResult getCurrentUser(HttpSession session) {
        SysUser user = (SysUser) session.getAttribute("loginUser");
        if (user == null) {
            return ApiResult.unauthorized("用户未登录");
        }
        return ApiResult.success(user);
    }

    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    /**
     * API退出登录
     */
    @PostMapping("/api/logout")
    @ResponseBody
    public ApiResult logoutApi(HttpSession session) {
        session.invalidate();
        return ApiResult.success("退出成功");
    }

    /**
     * 根路径重定向到登录页
     */
    @GetMapping("/")
    public String index() {
        return "redirect:/login";
    }
}
