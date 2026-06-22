package com.travel.entity;

import java.util.Date;

/**
 * 游客评论实体类（对应visitor_comment表）
 * 存储游客对景点的评价信息
 */
public class VisitorComment {
    // 主键ID（对应comment_id）
    private Integer commentId;

    // 关联景点ID（外键，对应scenic_info表）
    private Integer scenicId;

    // 关联用户ID（外键，对应sys_user表，评价者）
    private Integer userId;

    // 评分（1-5星）
    private Integer rating;

    // 评价内容
    private String commentContent;

    // 评价时间
    private Date commentTime;

    // 关联的景点名称（非数据库字段，用于展示）
    private String scenicName;

    // 关联的用户名（非数据库字段，用于展示）
    private String username;

    // 关联的用户真实姓名（非数据库字段，用于展示）
    private String realName;

    // 无参构造器（MyBatis反射需要）
    public VisitorComment() {
    }

    // 全参构造器
    public VisitorComment(Integer commentId, Integer scenicId, Integer userId, 
                          Integer rating, String commentContent, Date commentTime) {
        this.commentId = commentId;
        this.scenicId = scenicId;
        this.userId = userId;
        this.rating = rating;
        this.commentContent = commentContent;
        this.commentTime = commentTime;
    }

    // Getter & Setter 方法
    public Integer getCommentId() {
        return commentId;
    }

    public void setCommentId(Integer commentId) {
        this.commentId = commentId;
    }

    public Integer getScenicId() {
        return scenicId;
    }

    public void setScenicId(Integer scenicId) {
        this.scenicId = scenicId;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Integer getRating() {
        return rating;
    }

    public void setRating(Integer rating) {
        this.rating = rating;
    }

    public String getCommentContent() {
        return commentContent;
    }

    public void setCommentContent(String commentContent) {
        this.commentContent = commentContent;
    }

    public Date getCommentTime() {
        return commentTime;
    }

    public void setCommentTime(Date commentTime) {
        this.commentTime = commentTime;
    }

    public String getScenicName() {
        return scenicName;
    }

    public void setScenicName(String scenicName) {
        this.scenicName = scenicName;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getRealName() {
        return realName;
    }

    public void setRealName(String realName) {
        this.realName = realName;
    }

    @Override
    public String toString() {
        return "VisitorComment{" +
                "commentId=" + commentId +
                ", scenicId=" + scenicId +
                ", userId=" + userId +
                ", rating=" + rating +
                ", commentContent='" + commentContent + '\'' +
                ", commentTime=" + commentTime +
                ", scenicName='" + scenicName + '\'' +
                ", username='" + username + '\'' +
                ", realName='" + realName + '\'' +
                '}';
    }
}