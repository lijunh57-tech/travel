package com.travel.mapper;

import com.travel.entity.SysUser;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统用户Mapper接口（对应sys_user表）
 * 核心功能：登录验证、用户查询
 */
public interface SysUserMapper {

    /**
     * 登录核心方法：根据用户名+加密密码查询用户
     * @param username 登录用户名
     * @param password MD5加密后的密码
     * @return 匹配的用户信息（null=无此用户/密码错误）
     */
    SysUser queryUserInfoByNameAndPassword(
            @Param("username") String username,
            @Param("password") String password);

    /**
     * 扩展方法：根据用户ID查询用户（可选，供后续功能使用）
     * @param userId 用户主键ID
     * @return 用户信息
     */
    SysUser selectByPrimaryKey(Integer userId);

    /**
     * 扩展方法：新增用户（可选，供管理员添加用户使用）
     * @param record 用户信息
     * @return 受影响行数
     */
    int insert(SysUser record);

    /**
     * 扩展方法：修改用户信息（可选）
     * @param record 用户信息
     * @return 受影响行数
     */
    int updateByPrimaryKeySelective(SysUser record);

    /**
     * 统计用户总数
     * @return 用户总数
     */
    long countUsers();

    List<SysUser> queryUsers(@Param("username") String username,
                             @Param("userRole") Integer userRole,
                             @Param("offset") int offset,
                             @Param("limit") int limit);

    long countUsersByCondition(@Param("username") String username,
                               @Param("userRole") Integer userRole);

    SysUser queryByUsername(@Param("username") String username);

    int insertUser(SysUser record);

    int deleteByUserId(@Param("userId") Integer userId);

    int updatePassword(@Param("userId") Integer userId,
                       @Param("password") String password);
}
