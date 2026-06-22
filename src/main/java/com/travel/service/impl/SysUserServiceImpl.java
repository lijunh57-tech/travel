package com.travel.service.impl;

import com.travel.entity.SysUser;
import com.travel.mapper.SysUserMapper;
import com.travel.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SysUserServiceImpl implements SysUserService {

    @Autowired
    private SysUserMapper sysUserMapper;

    @Override
    public SysUser queryUserInfoByNameAndPassword(String username, String password) {
        return sysUserMapper.queryUserInfoByNameAndPassword(username, password);
    }

    @Override
    public long getUserCount() {
        return sysUserMapper.countUsers();
    }

    @Override
    public List<SysUser> queryUsers(String username, Integer userRole, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        return sysUserMapper.queryUsers(username, userRole, offset, pageSize);
    }

    @Override
    public long countUsersByCondition(String username, Integer userRole) {
        return sysUserMapper.countUsersByCondition(username, userRole);
    }

    @Override
    public boolean addUser(SysUser user) {
        return sysUserMapper.insertUser(user) > 0;
    }

    @Override
    public boolean deleteUser(Integer userId) {
        return sysUserMapper.deleteByUserId(userId) > 0;
    }

    @Override
    public boolean updatePassword(Integer userId, String password) {
        return sysUserMapper.updatePassword(userId, password) > 0;
    }

    @Override
    public SysUser queryByUsername(String username) {
        return sysUserMapper.queryByUsername(username);
    }

    @Override
    public SysUser queryById(Integer userId) {
        return sysUserMapper.selectByPrimaryKey(userId);
    }

    @Override
    public boolean updateUser(SysUser user) {
        return sysUserMapper.updateByPrimaryKeySelective(user) > 0;
    }
}
