package com.travel.controller;

import com.travel.common.ApiResult;
import com.travel.entity.VisitorComment;
import com.travel.service.VisitorCommentService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 游客评论 Controller
 */
@RestController
@RequestMapping("/comment")
public class CommentController {

    @Resource
    private VisitorCommentService visitorCommentService;

    /**
     * 根据景点ID查询评论列表（游客端）
     * GET /comment/list?scenicId=1
     */
    @GetMapping("/list")
    public ApiResult<List<VisitorComment>> getCommentsByScenicId(@RequestParam Integer scenicId) {
        try {
            List<VisitorComment> comments = visitorCommentService.queryByScenicId(scenicId);
            return ApiResult.success(comments);
        } catch (Exception e) {
            return ApiResult.error("查询评论失败: " + e.getMessage());
        }
    }

    /**
     * 获取景点的评论统计信息
     * GET /comment/stats?scenicId=1
     */
    @GetMapping("/stats")
    public ApiResult<Map<String, Object>> getCommentStats(@RequestParam Integer scenicId) {
        try {
            int count = visitorCommentService.countByScenicId(scenicId);
            Double avgRating = visitorCommentService.avgRatingByScenicId(scenicId);
            
            Map<String, Object> stats = new HashMap<>();
            stats.put("commentCount", count);
            stats.put("avgRating", avgRating != null ? avgRating : 0);
            
            return ApiResult.success(stats);
        } catch (Exception e) {
            return ApiResult.error("查询评论统计失败: " + e.getMessage());
        }
    }

    /**
     * 添加评论（游客端）
     * POST /comment/add
     * 参数: scenicId, rating, commentContent
     */
    @PostMapping("/add")
    public ApiResult<String> addComment(@RequestBody VisitorComment comment, HttpSession session) {
        try {
            // 从session中获取当前登录用户
            Object userIdObj = session.getAttribute("userId");
            if (userIdObj == null) {
                return ApiResult.error("请先登录");
            }
            
            Integer userId = (Integer) userIdObj;
            comment.setUserId(userId);
            
            boolean success = visitorCommentService.addComment(comment);
            if (success) {
                return ApiResult.success("评论成功");
            } else {
                return ApiResult.error("评论失败，请检查评分是否在1-5之间");
            }
        } catch (Exception e) {
            return ApiResult.error("添加评论失败: " + e.getMessage());
        }
    }

    /**
     * 查询当前用户的评论列表
     * GET /comment/myComments
     */
    @GetMapping("/myComments")
    public ApiResult<List<VisitorComment>> getMyComments(HttpSession session) {
        try {
            Object userIdObj = session.getAttribute("userId");
            if (userIdObj == null) {
                return ApiResult.error("请先登录");
            }
            
            Integer userId = (Integer) userIdObj;
            List<VisitorComment> comments = visitorCommentService.queryByUserId(userId);
            return ApiResult.success(comments);
        } catch (Exception e) {
            return ApiResult.error("查询我的评论失败: " + e.getMessage());
        }
    }

    // ==================== 管理员端接口 ====================

    /**
     * 查询所有评论（管理员端）
     * GET /admin/comment/all
     */
    @GetMapping("/admin/all")
    public ApiResult<List<VisitorComment>> getAllComments() {
        try {
            List<VisitorComment> comments = visitorCommentService.queryAllComments();
            return ApiResult.success(comments);
        } catch (Exception e) {
            return ApiResult.error("查询所有评论失败: " + e.getMessage());
        }
    }

    /**
     * 分页查询评论（管理员端）
     * GET /admin/comment/page?page=1&limit=10
     */
    @GetMapping("/admin/page")
    public ApiResult<Map<String, Object>> getCommentsPage(
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "limit", defaultValue = "10") int limit) {
        try {
            int offset = (page - 1) * limit;
            Map<String, Object> params = new HashMap<>();
            params.put("offset", offset);
            params.put("limit", limit);
            
            List<VisitorComment> comments = visitorCommentService.queryCommentsPage(params);
            int total = visitorCommentService.countAllComments();
            
            Map<String, Object> result = new HashMap<>();
            result.put("data", comments);
            result.put("count", total);
            
            return ApiResult.success(result);
        } catch (Exception e) {
            return ApiResult.error("分页查询评论失败: " + e.getMessage());
        }
    }

    /**
     * 删除评论（管理员端）
     * POST /admin/comment/delete
     * 参数: commentId
     */
    @PostMapping("/admin/delete")
    public ApiResult<String> deleteComment(@RequestParam Integer commentId) {
        try {
            boolean success = visitorCommentService.deleteComment(commentId);
            if (success) {
                return ApiResult.success("删除成功");
            } else {
                return ApiResult.error("删除失败");
            }
        } catch (Exception e) {
            return ApiResult.error("删除评论失败: " + e.getMessage());
        }
    }
}