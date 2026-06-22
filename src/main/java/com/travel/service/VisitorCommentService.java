package com.travel.service;

import com.travel.entity.VisitorComment;

import java.util.List;
import java.util.Map;

/**
 * 游客评论 Service 接口
 */
public interface VisitorCommentService {

    /**
     * 查询所有评论（管理员端）
     * @return 评论列表
     */
    List<VisitorComment> queryAllComments();

    /**
     * 根据景点ID查询评论列表（游客端）
     * @param scenicId 景点ID
     * @return 评论列表
     */
    List<VisitorComment> queryByScenicId(Integer scenicId);

    /**
     * 根据用户ID查询评论列表
     * @param userId 用户ID
     * @return 评论列表
     */
    List<VisitorComment> queryByUserId(Integer userId);

    /**
     * 添加评论
     * @param comment 评论对象
     * @return 是否成功
     */
    boolean addComment(VisitorComment comment);

    /**
     * 删除评论（管理员）
     * @param commentId 评论ID
     * @return 是否成功
     */
    boolean deleteComment(Integer commentId);

    /**
     * 统计景点评论数
     * @param scenicId 景点ID
     * @return 评论数
     */
    int countByScenicId(Integer scenicId);

    /**
     * 统计景点平均评分
     * @param scenicId 景点ID
     * @return 平均评分
     */
    Double avgRatingByScenicId(Integer scenicId);

    /**
     * 分页查询评论（管理员端）
     * @param params 查询参数（包含page, limit等）
     * @return 评论列表
     */
    List<VisitorComment> queryCommentsPage(Map<String, Object> params);

    /**
     * 统计评论总数（管理员端）
     * @return 评论总数
     */
    int countAllComments();

    /**
     * 统计今天的评论数量
     */
    int countTodayComments();
}
