package com.travel.service.impl;

import com.travel.entity.RouteRecommend;
import com.travel.mapper.RouteRecommendMapper;
import com.travel.service.RouteRecommendService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class RouteRecommendServiceImpl implements RouteRecommendService {

    @Autowired
    private RouteRecommendMapper routeRecommendMapper;

    @Override
    public List<RouteRecommend> queryByPage(String routeName, Integer routeType, Integer status, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        return routeRecommendMapper.queryByPage(routeName, routeType, status, offset, pageSize);
    }

    @Override
    public int countByCondition(String routeName, Integer routeType, Integer status) {
        return routeRecommendMapper.countByCondition(routeName, routeType, status);
    }

    @Override
    public int getActiveRouteCount() {
        // status=1 表示生效的路线
        return routeRecommendMapper.countByCondition(null, null, 1);
    }

    @Override
    public RouteRecommend getById(Integer routeId) {
        return routeRecommendMapper.selectById(routeId);
    }

    @Override
    public boolean add(RouteRecommend routeRecommend) {
        return routeRecommendMapper.insert(routeRecommend) > 0;
    }

    @Override
    public boolean update(RouteRecommend routeRecommend) {
        return routeRecommendMapper.update(routeRecommend) > 0;
    }

    @Override
    public boolean deleteById(Integer routeId) {
        return routeRecommendMapper.deleteById(routeId) > 0;
    }

    @Override
    public List<RouteRecommend> getHotRoutes(int limit) {
        return routeRecommendMapper.getHotRoutes(limit);
    }

    @Override
    public List<RouteRecommend> getAllActiveRoutes() {
        return routeRecommendMapper.getAllActiveRoutes();
    }

    @Override
    public Map<String, Object> getRouteDetailWithScenic(Integer routeId) {
        // 获取路线基本信息
        Map<String, Object> routeDetail = routeRecommendMapper.getRouteDetailWithScenic(routeId);
        if (routeDetail == null) {
            return null;
        }
        // 获取景点列表
        List<Map<String, Object>> scenics = routeRecommendMapper.getScenicsByRouteId(routeId);
        routeDetail.put("scenics", scenics);
        return routeDetail;
    }
}
