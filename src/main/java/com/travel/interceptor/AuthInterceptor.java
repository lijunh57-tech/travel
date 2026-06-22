package com.travel.interceptor;

import com.travel.entity.SysUser;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * 权限拦截器
 */
public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String requestURI = request.getRequestURI();
        String contextPath = request.getContextPath();
        boolean apiRequest = isApiRequest(request, requestURI, contextPath);

        // 放行登录和注册相关路径
        if (requestURI.startsWith(contextPath + "/login") ||
            requestURI.startsWith(contextPath + "/api/login") ||
            requestURI.startsWith(contextPath + "/register") ||
            requestURI.startsWith(contextPath + "/api/register") ||
            requestURI.equals(contextPath + "/") ||
            requestURI.equals(contextPath)) {
            return true;
        }

        // 放行静态资源
        if (requestURI.startsWith(contextPath + "/css/") ||
            requestURI.startsWith(contextPath + "/js/") ||
            requestURI.startsWith(contextPath + "/images/") ||
            requestURI.startsWith(contextPath + "/audio/") ||
            requestURI.startsWith(contextPath + "/lib/")) {
            return true;
        }

        // 放行热门路线相关接口（允许未登录用户查看热门路线）
        if (requestURI.startsWith(contextPath + "/route/getAllRoutes") ||
            requestURI.startsWith(contextPath + "/route/getHotRoutes")) {
            return true;
        }

        HttpSession session = request.getSession();
        SysUser user = (SysUser) session.getAttribute("loginUser");

        // 未登录
        if (user == null) {
            if (apiRequest) {
                writeJson(response, 401, "用户未登录");
            } else {
                response.sendRedirect(contextPath + "/login");
            }
            return false;
        }

        // 管理员路径校验
        if (requestURI.startsWith(contextPath + "/admin/") ||
            requestURI.startsWith(contextPath + "/iadmin/")) {
            if (user.getUserRole() == null || user.getUserRole() != 1) {
                if (apiRequest) {
                    writeJson(response, 403, "权限不足");
                } else {
                    response.sendRedirect(contextPath + "/login");
                }
                return false;
            }
        }

        // 游客路径校验
        if (requestURI.startsWith(contextPath + "/visitor/")) {
            Integer role = user.getUserRole();
            if (role == null || (role != 0 && role != 1)) {
                if (apiRequest) {
                    writeJson(response, 403, "权限不足");
                } else {
                    response.sendRedirect(contextPath + "/login");
                }
                return false;
            }
        }

        return true;
    }

    private boolean isApiRequest(HttpServletRequest request, String requestURI, String contextPath) {
        if (requestURI.startsWith(contextPath + "/api/") ||
            requestURI.startsWith(contextPath + "/admin/api/") ||
            requestURI.startsWith(contextPath + "/iadmin/api/") ||
            requestURI.startsWith(contextPath + "/visitor/api/")) {
            return true;
        }
        String accept = request.getHeader("Accept");
        String requestedWith = request.getHeader("X-Requested-With");
        return (accept != null && accept.contains("application/json")) ||
               "XMLHttpRequest".equalsIgnoreCase(requestedWith);
    }

    private void writeJson(HttpServletResponse response, int code, String msg) throws Exception {
        response.setStatus(code);
        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write("{\"code\":" + code + ",\"msg\":\"" + msg + "\",\"data\":null}");
    }
}
