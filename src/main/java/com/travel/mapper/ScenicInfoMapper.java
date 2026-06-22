package com.travel.mapper;

import com.travel.entity.ScenicInfo;
import com.travel.entity.ScenicType;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 景点信息 Mapper 接口
 */
public interface ScenicInfoMapper {

    // ==================== 游客端接口 ====================

    /**
     * 查询所有正常状态（status=1）的景点，并关联类型名称
     * @return 景点列表
     */
    List<ScenicInfo> queryAllNormalScenic();

    /**
     * 增加景点点击量
     * @param scenicId 景点ID
     * @return 影响行数
     */
    int incrementClickCount(@Param("scenicId") int scenicId);

    // ==================== 管理员端接口 ====================

    /**
     * 分页查询景点（支持按名称和类型筛选）
     * @param scenicName 景点名称（模糊查询）
     * @param typeId 类型ID（精确匹配，可为空）
     * @param offset 偏移量
     * @param limit 每页条数
     * @return 景点列表
     */
    List<ScenicInfo> queryScenicByPage(@Param("scenicName") String scenicName,
                                       @Param("typeId") Integer typeId,
                                       @Param("offset") int offset,
                                       @Param("limit") int limit);

    /**
     * 统计景点数量（用于分页）
     * @param scenicName 景点名称（模糊查询）
     * @param typeId 类型ID（精确匹配，可为空）
     * @return 总记录数
     */
    int countScenic(@Param("scenicName") String scenicName,
                    @Param("typeId") Integer typeId);

    /**
     * 根据ID查询单个景点
     * @param scenicId 景点ID
     * @return 景点对象
     */
    ScenicInfo queryScenicById(@Param("scenicId") int scenicId);

    /**
     * 新增景点
     * @param scenic 景点对象
     * @return 影响行数
     */
    int insertScenic(ScenicInfo scenic);

    /**
     * 更新景点信息
     * @param scenic 景点对象
     * @return 影响行数
     */
    int updateScenic(ScenicInfo scenic);

    /**
     * 删除景点
     * @param scenicId 景点ID
     * @return 影响行数
     */
    int deleteScenic(@Param("scenicId") int scenicId);

    /**
     * 获取所有景点类型
     * @return 类型列表
     */
    List<ScenicType> getAllTypes();

    // ==================== 统计相关接口 ====================

    /**
     * 统计所有景点总点击量
     * @return 总点击量
     */
    int sumClickCount();

    /**
     * 获取热门景点（按点击量降序）
     * @param limit 限制条数
     * @return 景点列表（包含名称和点击量）
     */
    List<ScenicInfo> getTopScenic(@Param("limit") int limit);

    /**
     * 获取景点类型统计数据（每个类型的景点数量）
     * @return 类型统计数据列表（包含typeId, name, counts）
     */
    List<Map<String, Object>> getTypeCounts();
}