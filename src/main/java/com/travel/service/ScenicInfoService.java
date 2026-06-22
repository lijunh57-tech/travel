package com.travel.service;

import com.travel.entity.ScenicInfo;
import com.travel.entity.ScenicType;

import java.util.List;
import java.util.Map;

public interface ScenicInfoService {

    // ==================== 游客端 ====================
    /**
     * 获取所有正常状态的景点（用于游客首页）
     */
    List<ScenicInfo> getAllNormalScenic();

    /**
     * 增加景点点击量
     */
    boolean addClickCount(int scenicId);

    // ==================== 管理员端 ====================
    /**
     * 分页查询景点（支持条件筛选）
     */
    List<ScenicInfo> getScenicByPage(String scenicName, Integer typeId, int pageNum, int pageSize);

    /**
     * 统计景点总数
     */
    int getScenicCount(String scenicName, Integer typeId);

    /**
     * 根据ID查询单个景点
     */
    ScenicInfo getScenicById(int scenicId);

    /**
     * 新增景点
     */
    boolean addScenic(ScenicInfo scenic);

    /**
     * 修改景点
     */
    boolean updateScenic(ScenicInfo scenic);

    /**
     * 删除景点
     */
    boolean deleteScenic(int scenicId);

    /**
     * 获取所有景点类型
     */
    List<ScenicType> getAllTypes();

    // ==================== 统计 ====================
    /**
     * 获取所有景点总点击量
     */
    int getTotalClickCount();

    /**
     * 获取热门景点（前N个）
     */
    List<ScenicInfo> getTopScenic(int limit);

    /**
     * 获取景点类型统计数据（每个类型的景点数量）
     * @return 类型统计数据列表
     */
    List<Map<String, Object>> getTypeCounts();
}