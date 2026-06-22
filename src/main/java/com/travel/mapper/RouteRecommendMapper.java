package com.travel.mapper;

import com.travel.entity.RouteRecommend;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

public interface RouteRecommendMapper {
    List<RouteRecommend> queryByPage(@Param("routeName") String routeName,
                                     @Param("routeType") Integer routeType,
                                     @Param("status") Integer status,
                                     @Param("offset") int offset,
                                     @Param("limit") int limit);

    int countByCondition(@Param("routeName") String routeName,
                         @Param("routeType") Integer routeType,
                         @Param("status") Integer status);

    RouteRecommend selectById(@Param("routeId") Integer routeId);

    int insert(RouteRecommend route);

    int update(RouteRecommend route);

    int deleteById(@Param("routeId") Integer routeId);

    /**
     * 获取热门路线推荐（route_type=0 且 status=1）
     */
    List<RouteRecommend> getHotRoutes(@Param("limit") int limit);

    /**
     * 获取所有状态正常的路线（status=1）
     * @return 所有生效的路线列表
     */
    List<RouteRecommend> getAllActiveRoutes();

    /**
     * 根据路线ID查询路线详情（含景点列表）
     * @param routeId 路线ID
     * @return 路线详情Map（包含路线信息和景点列表）
     */
    Map<String, Object> getRouteDetailWithScenic(@Param("routeId") Integer routeId);

    /**
     * 根据路线ID查询景点列表（按顺序）
     * @param routeId 路线ID
     * @return 景点列表
     */
    List<Map<String, Object>> getScenicsByRouteId(@Param("routeId") Integer routeId);
}
