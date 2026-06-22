package com.travel.controller;

import com.travel.common.ApiResult;
import com.travel.entity.RouteRecommend;
import com.travel.entity.ScenicInfo;
import com.travel.entity.ScenicType;
import com.travel.entity.SysUser;
import com.travel.service.RouteRecommendService;
import com.travel.service.ScenicInfoService;
import com.travel.service.SysUserService;
import com.travel.service.VisitorCommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping({"/admin", "/iadmin"})
public class AdminController {

    @Autowired
    private ScenicInfoService scenicInfoService;

    @Autowired
    private SysUserService sysUserService;

    @Autowired
    private RouteRecommendService routeRecommendService;

    @Autowired
    private VisitorCommentService visitorCommentService;

    @GetMapping({"", "/", "/index"})
    public String index(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Dashboard");
        return "admin/index";
    }

    @GetMapping("/user")
    public String user(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "User Management");
        return "admin/user";
    }

    @GetMapping("/scenic")
    public String scenic(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Scenic Management");
        return "admin/scenic";
    }

    @GetMapping("/route")
    public String route(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Route Management");
        return "admin/route";
    }

    @GetMapping("/comment")
    public String comment(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Comment Management");
        return "admin/comment";
    }

    @GetMapping("/statistics")
    public String statistics(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Statistics");
        return "admin/statistics";
    }

    /**
     * 景点类型统计页面
     */
    @GetMapping("/count/scenicStatistic")
    public String scenicStatistic(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        // 获取景点类型统计数据
        List<Map<String, Object>> typeCounts = scenicInfoService.getTypeCounts();
        model.addAttribute("list", typeCounts);
        putBaseModel(session, model, "ScenicStatistic");
        return "count/scenicStatistic";
    }

    /**
     * 获取统计数据API
     */
    @GetMapping("/api/statistics")
    @ResponseBody
    public ApiResult getStatisticsApi(HttpSession session) {
        if (!isAdmin(session)) {
            return ApiResult.error("未登录");
        }
        
        Map<String, Object> stats = new HashMap<>();
        stats.put("scenicCount", scenicInfoService.getScenicCount(null, null));
        // userRole=0 表示游客用户
        stats.put("visitorUserCount", sysUserService.countUsersByCondition(null, 0));
        stats.put("totalClick", scenicInfoService.getTotalClickCount());
        stats.put("activeRouteCount", routeRecommendService.getActiveRouteCount());
        
        return ApiResult.success(stats);
    }

    /**
     * 获取热门景点排行API
     */
    @GetMapping("/api/hotScenics")
    @ResponseBody
    public ApiResult getHotScenicsApi(HttpSession session) {
        if (!isAdmin(session)) {
            return ApiResult.error("未登录");
        }
        
        List<ScenicInfo> hotScenics = scenicInfoService.getTopScenic(10);
        return ApiResult.success(hotScenics);
    }

    @GetMapping("/settings")
    public String settings(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Settings");
        return "admin/settings";
    }

    @GetMapping("/help")
    public String help(HttpSession session, Model model) {
        if (!isAdmin(session)) {
            return "redirect:/login";
        }
        putBaseModel(session, model, "Help");
        return "admin/help";
    }

    @GetMapping("/stats")
    @ResponseBody
    public ApiResult stats(HttpSession session) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        Map<String, Object> data = new HashMap<>();
        int scenicCount = scenicInfoService.getScenicCount(null, null);
        long userCount = sysUserService.getUserCount();
        long visitorUserCount = sysUserService.countUsersByCondition(null, 0);
        long adminUserCount = sysUserService.countUsersByCondition(null, 1);
        int totalClick = scenicInfoService.getTotalClickCount();
        int routeCount = routeRecommendService.countByCondition(null, null, null);
        int activeRouteCount = routeRecommendService.countByCondition(null, null, 1);
        List<ScenicInfo> topScenic = scenicInfoService.getTopScenic(10);

        data.put("scenicCount", scenicCount);
        data.put("userCount", userCount);
        data.put("visitorUserCount", visitorUserCount);
        data.put("adminUserCount", adminUserCount);
        data.put("totalClick", totalClick);
        data.put("routeCount", routeCount);
        data.put("activeRouteCount", activeRouteCount);
        int todayVisit = visitorCommentService.countTodayComments();
        data.put("topScenic", topScenic == null ? Collections.emptyList() : topScenic);
        data.put("todayVisit", todayVisit);
        return ApiResult.success(data);
    }

    @GetMapping("/api/scenic/types")
    @ResponseBody
    public ApiResult scenicTypes(HttpSession session) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        List<ScenicType> list = scenicInfoService.getAllTypes();
        return ApiResult.success(list == null ? Collections.emptyList() : list);
    }

    @GetMapping("/api/scenic/list")
    @ResponseBody
    public ApiResult scenicList(HttpSession session,
                                @RequestParam(required = false) String scenicName,
                                @RequestParam(required = false) Integer typeId,
                                @RequestParam(defaultValue = "1") Integer pageNum,
                                @RequestParam(defaultValue = "10") Integer pageSize) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        int p = pageNum == null || pageNum < 1 ? 1 : pageNum;
        int s = pageSize == null || pageSize < 1 ? 10 : pageSize;
        List<ScenicInfo> rows = scenicInfoService.getScenicByPage(scenicName, typeId, p, s);
        int total = scenicInfoService.getScenicCount(scenicName, typeId);
        Map<String, Object> data = new HashMap<>();
        data.put("rows", rows);
        data.put("total", total);
        return ApiResult.success(data);
    }

    @PostMapping("/api/scenic/add")
    @ResponseBody
    public ApiResult addScenic(HttpSession session, @RequestBody Map<String, Object> req) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        String scenicName = str(req.get("scenicName"));
        Integer typeId = toInt(req.get("typeId"));
        String address = str(req.get("address"));
        String openingHours = str(req.get("openingHours"));
        BigDecimal ticketPrice = toDecimal(req.get("ticketPrice"));
        String scenicDesc = str(req.get("scenicDesc"));
        String audioUrl = str(req.get("audioUrl"));
        String scenicImg = str(req.get("scenicImg"));
        String navUrl = str(req.get("navUrl"));
        Integer status = toInt(req.get("status"));

        String checkMsg = validateScenicInput(scenicName, typeId, address, openingHours, ticketPrice, scenicDesc, scenicImg, audioUrl, status);
        if (checkMsg != null) {
            return ApiResult.badRequest(checkMsg);
        }

        ScenicInfo scenic = new ScenicInfo();
        scenic.setScenicName(scenicName);
        scenic.setTypeId(typeId);
        scenic.setAddress(address);
        scenic.setOpeningHours(openingHours);
        scenic.setTicketPrice(ticketPrice);
        scenic.setScenicDesc(defaultIfBlank(scenicDesc, ""));
        scenic.setAudioUrl(defaultIfBlank(audioUrl, ""));
        scenic.setScenicImg(defaultIfBlank(scenicImg, ""));
        scenic.setNavUrl(defaultIfBlank(navUrl, ""));
        scenic.setStatus(status == null ? 1 : status);

        boolean ok = scenicInfoService.addScenic(scenic);
        return ok ? ApiResult.success("新增成功", null) : ApiResult.error("新增失败");
    }

    @PostMapping("/api/scenic/update")
    @ResponseBody
    public ApiResult updateScenic(HttpSession session, @RequestBody Map<String, Object> req) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        Integer scenicId = toInt(req.get("scenicId"));
        if (scenicId == null) {
            return ApiResult.badRequest("缺少景点ID");
        }
        ScenicInfo old = scenicInfoService.getScenicById(scenicId);
        if (old == null) {
            return ApiResult.notFound("景点不存在");
        }

        String scenicName = str(req.get("scenicName"));
        Integer typeId = toInt(req.get("typeId"));
        String address = str(req.get("address"));
        String openingHours = str(req.get("openingHours"));
        BigDecimal ticketPrice = toDecimal(req.get("ticketPrice"));
        String scenicDesc = str(req.get("scenicDesc"));
        String audioUrl = str(req.get("audioUrl"));
        String scenicImg = str(req.get("scenicImg"));
        String navUrl = str(req.get("navUrl"));
        Integer status = toInt(req.get("status"));

        String checkMsg = validateScenicInput(scenicName, typeId, address, openingHours, ticketPrice, scenicDesc, scenicImg, audioUrl, status);
        if (checkMsg != null) {
            return ApiResult.badRequest(checkMsg);
        }

        old.setScenicName(scenicName);
        old.setTypeId(typeId);
        old.setAddress(address);
        old.setOpeningHours(openingHours);
        old.setTicketPrice(ticketPrice);
        old.setScenicDesc(defaultIfBlank(scenicDesc, ""));
        old.setAudioUrl(defaultIfBlank(audioUrl, ""));
        old.setScenicImg(defaultIfBlank(scenicImg, ""));
        if (navUrl != null) {
            old.setNavUrl(defaultIfBlank(navUrl, ""));
        }
        old.setStatus(status == null ? 1 : status);

        boolean ok = scenicInfoService.updateScenic(old);
        return ok ? ApiResult.success("更新成功", null) : ApiResult.error("更新失败");
    }

    @PostMapping("/api/scenic/delete")
    @ResponseBody
    public ApiResult deleteScenic(HttpSession session, @RequestParam Integer scenicId) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        if (scenicId == null) {
            return ApiResult.badRequest("缺少景点ID");
        }
        boolean ok = scenicInfoService.deleteScenic(scenicId);
        return ok ? ApiResult.success("删除成功", null) : ApiResult.error("删除失败");
    }

    @GetMapping("/api/route/list")
    @ResponseBody
    public ApiResult routeList(HttpSession session,
                               @RequestParam(required = false) String routeName,
                               @RequestParam(required = false) Integer routeType,
                               @RequestParam(required = false) Integer status,
                               @RequestParam(defaultValue = "1") Integer pageNum,
                               @RequestParam(defaultValue = "20") Integer pageSize) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        int p = pageNum == null || pageNum < 1 ? 1 : pageNum;
        int s = pageSize == null || pageSize < 1 ? 20 : pageSize;
        List<RouteRecommend> rows = routeRecommendService.queryByPage(routeName, routeType, status, p, s);
        int total = routeRecommendService.countByCondition(routeName, routeType, status);
        Map<String, Object> data = new HashMap<>();
        data.put("rows", rows);
        data.put("total", total);
        return ApiResult.success(data);
    }

    @PostMapping("/api/route/add")
    @ResponseBody
    public ApiResult addRoute(HttpSession session, @RequestBody Map<String, Object> req) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        RouteRecommend route = buildRouteFromRequest(req);
        String check = validateRouteInput(route);
        if (check != null) {
            return ApiResult.badRequest(check);
        }
        SysUser current = (SysUser) session.getAttribute("loginUser");
        route.setUserId(current == null ? null : current.getUserId());
        boolean ok = routeRecommendService.add(route);
        return ok ? ApiResult.success("新增路线成功", null) : ApiResult.error("新增路线失败");
    }

    @PostMapping("/api/route/update")
    @ResponseBody
    public ApiResult updateRoute(HttpSession session, @RequestBody Map<String, Object> req) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        Integer routeId = toInt(req.get("routeId"));
        if (routeId == null) {
            return ApiResult.badRequest("缺少路线ID");
        }
        RouteRecommend old = routeRecommendService.getById(routeId);
        if (old == null) {
            return ApiResult.notFound("路线不存在");
        }
        RouteRecommend route = buildRouteFromRequest(req);
        route.setRouteId(routeId);
        route.setUserId(old.getUserId());
        String check = validateRouteInput(route);
        if (check != null) {
            return ApiResult.badRequest(check);
        }
        boolean ok = routeRecommendService.update(route);
        return ok ? ApiResult.success("更新路线成功", null) : ApiResult.error("更新路线失败");
    }

    @PostMapping("/api/route/delete")
    @ResponseBody
    public ApiResult deleteRoute(HttpSession session, @RequestParam Integer routeId) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        if (routeId == null) {
            return ApiResult.badRequest("缺少路线ID");
        }
        boolean ok = routeRecommendService.deleteById(routeId);
        return ok ? ApiResult.success("删除路线成功", null) : ApiResult.error("删除路线失败");
    }

    @GetMapping("/api/user/list")
    @ResponseBody
    public ApiResult userList(HttpSession session,
                              @RequestParam(required = false) String username,
                              @RequestParam(required = false) Integer userRole,
                              @RequestParam(defaultValue = "1") Integer pageNum,
                              @RequestParam(defaultValue = "10") Integer pageSize) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        int p = pageNum == null || pageNum < 1 ? 1 : pageNum;
        int s = pageSize == null || pageSize < 1 ? 10 : pageSize;
        List<SysUser> rows = sysUserService.queryUsers(username, userRole, p, s);
        long total = sysUserService.countUsersByCondition(username, userRole);
        Map<String, Object> data = new HashMap<>();
        data.put("rows", rows);
        data.put("total", total);
        return ApiResult.success(data);
    }

    @PostMapping("/api/user/add")
    @ResponseBody
    public ApiResult addUser(HttpSession session, @RequestBody Map<String, Object> req) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        String username = str(req.get("username"));
        String password = str(req.get("password"));
        String realName = str(req.get("realName"));
        String phone = str(req.get("phone"));
        Integer userRole = toInt(req.get("userRole"));

        String checkMsg = validateUserInput(username, password, realName, phone, userRole, true);
        if (checkMsg != null) {
            return ApiResult.badRequest(checkMsg);
        }

        SysUser exists = sysUserService.queryByUsername(username);
        if (exists != null) {
            return ApiResult.badRequest("用户名已存在");
        }

        SysUser user = new SysUser();
        user.setUsername(username);
        user.setPassword(password);
        user.setRealName(defaultIfBlank(realName, ""));
        user.setPhone(defaultIfBlank(phone, ""));
        user.setUserRole(userRole == null ? 0 : userRole);
        boolean ok = sysUserService.addUser(user);
        return ok ? ApiResult.success("新增成功", null) : ApiResult.error("新增失败");
    }

    @PostMapping("/api/user/update")
    @ResponseBody
    public ApiResult updateUser(HttpSession session, @RequestBody Map<String, Object> req) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        Integer userId = toInt(req.get("userId"));
        if (userId == null) {
            return ApiResult.badRequest("缺少用户ID");
        }
        SysUser old = sysUserService.queryById(userId);
        if (old == null) {
            return ApiResult.notFound("用户不存在");
        }

        String username = str(req.get("username"));
        String realName = str(req.get("realName"));
        String phone = str(req.get("phone"));
        Integer userRole = toInt(req.get("userRole"));

        String checkMsg = validateUserInput(username, null, realName, phone, userRole, false);
        if (checkMsg != null) {
            return ApiResult.badRequest(checkMsg);
        }

        if (!old.getUsername().equals(username)) {
            SysUser exists = sysUserService.queryByUsername(username);
            if (exists != null && !exists.getUserId().equals(userId)) {
                return ApiResult.badRequest("用户名已存在");
            }
        }

        SysUser current = (SysUser) session.getAttribute("loginUser");
        if (current != null && current.getUserId().equals(userId) && userRole != null && userRole != 1) {
            return ApiResult.badRequest("当前登录管理员不能降权为游客");
        }

        old.setUsername(username);
        old.setRealName(defaultIfBlank(realName, ""));
        old.setPhone(defaultIfBlank(phone, ""));
        old.setUserRole(userRole == null ? old.getUserRole() : userRole);

        boolean ok = sysUserService.updateUser(old);
        return ok ? ApiResult.success("更新成功", null) : ApiResult.error("更新失败");
    }

    @PostMapping("/api/user/delete")
    @ResponseBody
    public ApiResult deleteUser(HttpSession session, @RequestParam Integer userId) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        if (userId == null) {
            return ApiResult.badRequest("缺少用户ID");
        }
        SysUser current = (SysUser) session.getAttribute("loginUser");
        if (current != null && userId.equals(current.getUserId())) {
            return ApiResult.badRequest("不能删除当前登录账号");
        }
        boolean ok = sysUserService.deleteUser(userId);
        return ok ? ApiResult.success("删除成功", null) : ApiResult.error("删除失败");
    }

    @PostMapping("/api/user/resetPassword")
    @ResponseBody
    public ApiResult resetPassword(HttpSession session,
                                   @RequestParam Integer userId,
                                   @RequestParam String password) {
        if (!isAdmin(session)) {
            return ApiResult.unauthorized("Unauthorized");
        }
        if (userId == null || isBlank(password)) {
            return ApiResult.badRequest("参数不完整");
        }
        if (password.length() > 100) {
            return ApiResult.badRequest("密码长度不能超过100");
        }
        SysUser old = sysUserService.queryById(userId);
        if (old == null) {
            return ApiResult.notFound("用户不存在");
        }
        boolean ok = sysUserService.updatePassword(userId, password);
        return ok ? ApiResult.success("密码重置成功", null) : ApiResult.error("密码重置失败");
    }

    private RouteRecommend buildRouteFromRequest(Map<String, Object> req) {
        RouteRecommend route = new RouteRecommend();
        route.setRouteName(str(req.get("routeName")));
        route.setRouteDesc(str(req.get("routeDesc")));
        route.setStartPoint(str(req.get("startPoint")));
        route.setEndPoint(str(req.get("endPoint")));
        route.setRouteDuration(toInt(req.get("routeDuration")));
        route.setRouteType(toInt(req.get("routeType")));
        route.setStatus(toInt(req.get("status")));
        return route;
    }

    private String validateRouteInput(RouteRecommend route) {
        if (route == null) return "路线参数不能为空";
        if (isBlank(route.getRouteName())) return "路线名称不能为空";
        if (exceeds(route.getRouteName(), 100)) return "路线名称长度不能超过100";
        if (route.getRouteDesc() != null && route.getRouteDesc().length() > 5000) return "路线描述过长";
        if (isBlank(route.getStartPoint())) return "起点不能为空";
        if (exceeds(route.getStartPoint(), 200)) return "起点长度不能超过200";
        if (isBlank(route.getEndPoint())) return "终点不能为空";
        if (exceeds(route.getEndPoint(), 200)) return "终点长度不能超过200";
        if (route.getRouteDuration() == null || route.getRouteDuration() <= 0) return "路线时长必须是正整数";
        if (route.getRouteType() == null || (route.getRouteType() != 0 && route.getRouteType() != 1)) return "路线类型只能是0或1";
        if (route.getStatus() == null || (route.getStatus() != 0 && route.getStatus() != 1)) return "状态只能是0或1";
        return null;
    }

    private boolean isAdmin(HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        return loginUser != null && loginUser.getUserRole() != null && loginUser.getUserRole() == 1;
    }

    private void putBaseModel(HttpSession session, Model model, String pageTitle) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        model.addAttribute("pageTitle", pageTitle);
        model.addAttribute("username", loginUser == null ? "admin" : loginUser.getUsername());
    }

    private String str(Object v) {
        return v == null ? null : String.valueOf(v).trim();
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private Integer toInt(Object v) {
        if (v == null) return null;
        try {
            return Integer.parseInt(String.valueOf(v));
        } catch (Exception e) {
            return null;
        }
    }

    private BigDecimal toDecimal(Object v) {
        if (v == null) return BigDecimal.ZERO;
        try {
            return new BigDecimal(String.valueOf(v));
        } catch (Exception e) {
            return BigDecimal.ZERO;
        }
    }

    private String defaultIfBlank(String s, String defaultValue) {
        return isBlank(s) ? defaultValue : s;
    }

    private boolean exceeds(String s, int max) {
        return s != null && s.length() > max;
    }

    private String validateScenicInput(String scenicName,
                                       Integer typeId,
                                       String address,
                                       String openingHours,
                                       BigDecimal ticketPrice,
                                       String scenicDesc,
                                       String scenicImg,
                                       String audioUrl,
                                       Integer status) {
        if (isBlank(scenicName)) return "景点名称不能为空";
        if (exceeds(scenicName, 100)) return "景点名称长度不能超过100";
        if (typeId == null) return "请选择景点类型";
        if (!scenicTypeExists(typeId)) return "景点类型不存在";
        if (isBlank(address)) return "地址不能为空";
        if (exceeds(address, 200)) return "地址长度不能超过200";
        if (isBlank(openingHours)) return "开放时间不能为空";
        if (exceeds(openingHours, 100)) return "开放时间长度不能超过100";
        if (ticketPrice == null || ticketPrice.compareTo(BigDecimal.ZERO) < 0) return "门票价格不能小于0";
        if (scenicDesc != null && scenicDesc.length() > 5000) return "景点介绍过长";
        if (exceeds(scenicImg, 200)) return "图片URL长度不能超过200";
        if (exceeds(audioUrl, 200)) return "音频URL长度不能超过200";
        if (status != null && status != 0 && status != 1) return "状态值只能是0或1";
        return null;
    }

    private boolean scenicTypeExists(Integer typeId) {
        List<ScenicType> types = scenicInfoService.getAllTypes();
        if (types == null) return false;
        for (ScenicType type : types) {
            if (type != null && type.getTypeId() != null && type.getTypeId().equals(typeId)) {
                return true;
            }
        }
        return false;
    }

    private String validateUserInput(String username,
                                     String password,
                                     String realName,
                                     String phone,
                                     Integer userRole,
                                     boolean requirePassword) {
        if (isBlank(username)) return "用户名不能为空";
        if (exceeds(username, 50)) return "用户名长度不能超过50";
        if (requirePassword && isBlank(password)) return "密码不能为空";
        if (password != null && exceeds(password, 100)) return "密码长度不能超过100";
        if (exceeds(realName, 50)) return "姓名长度不能超过50";
        if (exceeds(phone, 20)) return "手机号长度不能超过20";
        if (userRole != null && userRole != 0 && userRole != 1) return "用户角色只能是0或1";
        return null;
    }
}
