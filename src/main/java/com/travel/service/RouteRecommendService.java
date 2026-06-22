package com.travel.service;

import com.travel.entity.RouteRecommend;

import java.util.List;
import java.util.Map;

public interface RouteRecommendService {
    List<RouteRecommend> queryByPage(String routeName, Integer routeType, Integer status, int pageNum, int pageSize);

    int countByCondition(String routeName, Integer routeType, Integer status);

    /**
     * 获取生效路线数量（status=1）
     * @return 生效路线数量
     */
    int getActiveRouteCount();

    RouteRecommend getById(Integer routeId);

    boolean add(RouteRecommend routeRecommend);

    boolean update(RouteRecommend routeRecommend);

    boolean deleteById(Integer routeId);

    /**
     * 获取热门路线推荐
     * @param limit 返回数量限制
     * @return 热门路线列表
     */
    List<RouteRecommend> getHotRoutes(int limit);

    /**
     * 获取所有状态正常的路线（status=1）
     * @return 所有生效的路线列表
     */
    List<RouteRecommend> getAllActiveRoutes();

    /**
     * 获取路线详情（含景点列表）
     * @param routeId 路线ID
     * @return 路线详情Map（包含路线信息和景点列表）
     */
    Map<String, Object> getRouteDetailWithScenic(Integer routeId);
}
