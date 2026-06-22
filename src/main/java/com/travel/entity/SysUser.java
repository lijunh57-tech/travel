package com.travel.entity;

import java.util.Date;

/**
 * 系统用户实体类（对应sys_user表）
 * 包含游客/管理员的账号信息，用于登录验证和权限控制
 */
public class SysUser {
    // 主键ID（对应user_id）
    private Integer userId;

    // 登录用户名（唯一）
    private String username;

    // 加密密码（MD5存储）
    private String password;

    // 真实姓名
    private String realName;

    // 手机号
    private String phone;

    // 用户角色：0-普通游客，1-管理员
    private Integer userRole;

    // 创建时间（默认当前时间）
    private Date createTime;

    // 更新时间（更新时自动刷新）
    private Date updateTime;

    // 无参构造器（MyBatis反射需要）
    public SysUser() {
    }

    // 全参构造器（可选，便于创建对象）
    public SysUser(Integer userId, String username, String password, String realName, String phone, Integer userRole, Date createTime, Date updateTime) {
        this.userId = userId;
        this.username = username;
        this.password = password;
        this.realName = realName;
        this.phone = phone;
        this.userRole = userRole;
        this.createTime = createTime;
        this.updateTime = updateTime;
    }

    // Getter & Setter 方法（必须完整，MyBatis映射字段需要）
    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRealName() {
        return realName;
    }

    public void setRealName(String realName) {
        this.realName = realName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Integer getUserRole() {
        return userRole;
    }

    public void setUserRole(Integer userRole) {
        this.userRole = userRole;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    // 可选：重写toString，便于调试
    @Override
    public String toString() {
        return "SysUser{" +
                "userId=" + userId +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", realName='" + realName + '\'' +
                ", phone='" + phone + '\'' +
                ", userRole=" + userRole +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                '}';
    }
}