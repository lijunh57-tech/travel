package com.travel.service.impl;

import com.travel.entity.ScenicInfo;
import com.travel.entity.ScenicType;
import com.travel.mapper.ScenicInfoMapper;
import com.travel.service.ScenicInfoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ScenicInfoServiceImpl implements ScenicInfoService {

    @Autowired
    private ScenicInfoMapper scenicInfoMapper;

    @Override
    public List<ScenicInfo> getAllNormalScenic() {
        return scenicInfoMapper.queryAllNormalScenic();
    }

    @Override
    public boolean addClickCount(int scenicId) {
        return scenicInfoMapper.incrementClickCount(scenicId) > 0;
    }

    @Override
    public List<ScenicInfo> getScenicByPage(String scenicName, Integer typeId, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        return scenicInfoMapper.queryScenicByPage(scenicName, typeId, offset, pageSize);
    }

    @Override
    public int getScenicCount(String scenicName, Integer typeId) {
        return scenicInfoMapper.countScenic(scenicName, typeId);
    }

    @Override
    public ScenicInfo getScenicById(int scenicId) {
        return scenicInfoMapper.queryScenicById(scenicId);
    }

    @Override
    public boolean addScenic(ScenicInfo scenic) {
        scenic.setStatus(1); // 默认正常
        return scenicInfoMapper.insertScenic(scenic) > 0;
    }

    @Override
    public boolean updateScenic(ScenicInfo scenic) {
        return scenicInfoMapper.updateScenic(scenic) > 0;
    }

    @Override
    public boolean deleteScenic(int scenicId) {
        return scenicInfoMapper.deleteScenic(scenicId) > 0;
    }

    @Override
    public List<ScenicType> getAllTypes() {
        return scenicInfoMapper.getAllTypes();
    }

    @Override
    public int getTotalClickCount() {
        return scenicInfoMapper.sumClickCount();
    }

    @Override
    public List<ScenicInfo> getTopScenic(int limit) {
        return scenicInfoMapper.getTopScenic(limit);
    }

    @Override
    public List<Map<String, Object>> getTypeCounts() {
        return scenicInfoMapper.getTypeCounts();
    }
}