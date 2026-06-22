package com.travel.controller;

import com.travel.entity.RouteRecommend;
import com.travel.service.RouteRecommendService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/route")
public class RouteController {

    @Resource
    private RouteRecommendService routeRecommendService;

    /**
     * 获取热门路线推荐
     * @param limit 返回数量限制，默认3条
     * @return 热门路线列表
     */
    @GetMapping("/getHotRoutes")
    public Map<String, Object> getHotRoutes(@RequestParam(defaultValue = "3") int limit) {
        Map<String, Object> result = new HashMap<>();
        try {
            List<RouteRecommend> routes = routeRecommendService.getHotRoutes(limit);
            result.put("code", 200);
            result.put("data", routes);
            result.put("msg", "success");
        } catch (Exception e) {
            result.put("code", 500);
            result.put("msg", "获取热门路线失败: " + e.getMessage());
        }
        return result;
    }

    /**
     * 获取所有状态正常的路线（包括热门路线和个性化路线）
     * @return 所有生效的路线列表
     */
    @GetMapping("/getAllRoutes")
    public Map<String, Object> getAllRoutes() {
        Map<String, Object> result = new HashMap<>();
        try {
            List<RouteRecommend> routes = routeRecommendService.getAllActiveRoutes();
            result.put("code", 200);
            result.put("data", routes);
            result.put("msg", "success");
        } catch (Exception e) {
            result.put("code", 500);
            result.put("msg", "获取所有路线失败: " + e.getMessage());
        }
        return result;
    }

    /**
     * 获取路线详情（包含路线信息和途经景点列表）
     */
    @GetMapping("/getRouteDetail")
    public Map<String, Object> getRouteDetail(@RequestParam Integer routeId) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 调用服务层方法获取包含景点的路线详情
            Map<String, Object> detail = routeRecommendService.getRouteDetailWithScenic(routeId);
            if (detail == null) {
                result.put("code", 404);
                result.put("msg", "路线不存在");
                return result;
            }
            result.put("code", 200);
            result.put("data", detail);
            result.put("msg", "success");
        } catch (Exception e) {
            result.put("code", 500);
            result.put("msg", "获取路线详情失败: " + e.getMessage());
        }
        return result;
    }
}
