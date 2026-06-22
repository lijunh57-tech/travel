package com.travel.service; // 正确路径

import com.travel.entity.SysUser;
import java.util.List;

/**
 * 用户服务接口（路径：com.travel.service）
 */
public interface SysUserService {
    /**
     * 根据用户名和密码查询用户（密码自动MD5加密）
     */
    SysUser queryUserInfoByNameAndPassword(String username, String password);
    
    /**
     * 获取用户总数
     */
    long getUserCount();

    List<SysUser> queryUsers(String username, Integer userRole, int pageNum, int pageSize);

    long countUsersByCondition(String username, Integer userRole);

    boolean addUser(SysUser user);

    boolean deleteUser(Integer userId);

    boolean updatePassword(Integer userId, String password);

    SysUser queryByUsername(String username);

    SysUser queryById(Integer userId);

    boolean updateUser(SysUser user);
}
