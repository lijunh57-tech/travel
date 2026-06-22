package com.travel.service.impl;

import com.travel.entity.VisitorComment;
import com.travel.mapper.VisitorCommentMapper;
import com.travel.service.VisitorCommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

/**
 * 游客评论 Service 实现类
 */
@Service
public class VisitorCommentServiceImpl implements VisitorCommentService {

    @Autowired
    private VisitorCommentMapper visitorCommentMapper;

    @Override
    public List<VisitorComment> queryAllComments() {
        return visitorCommentMapper.queryAllComments();
    }

    @Override
    public List<VisitorComment> queryByScenicId(Integer scenicId) {
        return visitorCommentMapper.queryByScenicId(scenicId);
    }

    @Override
    public List<VisitorComment> queryByUserId(Integer userId) {
        return visitorCommentMapper.queryByUserId(userId);
    }

    @Override
    public boolean addComment(VisitorComment comment) {
        // 验证评分范围
        if (comment.getRating() == null || comment.getRating() < 1 || comment.getRating() > 5) {
            return false;
        }
        // 验证必填字段
        if (comment.getScenicId() == null || comment.getUserId() == null) {
            return false;
        }
        return visitorCommentMapper.addComment(comment) > 0;
    }

    @Override
    public boolean deleteComment(Integer commentId) {
        return visitorCommentMapper.deleteComment(commentId) > 0;
    }

    @Override
    public int countByScenicId(Integer scenicId) {
        return visitorCommentMapper.countByScenicId(scenicId);
    }

    @Override
    public Double avgRatingByScenicId(Integer scenicId) {
        return visitorCommentMapper.avgRatingByScenicId(scenicId);
    }

    @Override
    public List<VisitorComment> queryCommentsPage(Map<String, Object> params) {
        return visitorCommentMapper.queryCommentsPage(params);
    }

    @Override
    public int countAllComments() {
        return visitorCommentMapper.countAllComments();
    }

    @Override
    public int countTodayComments() {
        return visitorCommentMapper.countTodayComments();
    }
}
