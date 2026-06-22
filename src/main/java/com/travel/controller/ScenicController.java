package com.travel.controller;

import com.travel.entity.ScenicInfo;
import com.travel.service.ScenicInfoService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/scenic")
public class ScenicController {

    @Resource
    private ScenicInfoService scenicInfoService;

    @GetMapping("/getScenicList")
    public Map<String, Object> getScenicList(
            @RequestParam(value = "type", required = false, defaultValue = "all") String type,
            @RequestParam(value = "keyword", required = false, defaultValue = "") String keyword) {

        Map<String, Object> result = new HashMap<>();
        try {
            List<ScenicInfo> scenicList = scenicInfoService.getAllNormalScenic();

            if (!"all".equals(type)) {
                Map<String, String> typeMapping = new HashMap<>();
                typeMapping.put("nature", "自然景观");
                typeMapping.put("culture", "人文古迹");
                typeMapping.put("leisure", "休闲娱乐");

                if (typeMapping.containsKey(type)) {
                    final String targetType = typeMapping.get(type);
                    scenicList = scenicList.stream()
                            .filter(item -> targetType.equals(item.getTypeName()))
                            .collect(Collectors.toList());
                }
            }

            if (!keyword.isEmpty()) {
                final String lowerKeyword = keyword.toLowerCase();
                scenicList = scenicList.stream()
                        .filter(item ->
                                (item.getScenicName() != null && item.getScenicName().toLowerCase().contains(lowerKeyword)) ||
                                        (item.getAddress() != null && item.getAddress().toLowerCase().contains(lowerKeyword)))
                        .collect(Collectors.toList());
            }

            for (ScenicInfo item : scenicList) {
                item.setIsCollected(Math.random() > 0.5);
                if (item.getScenicImg() == null || item.getScenicImg().isEmpty()) {
                    item.setScenicImg("https://via.placeholder.com/300x200?text=scenic");
                }
            }

            result.put("code", 200);
            result.put("msg", "success");
            result.put("data", scenicList);
        } catch (Exception e) {
            e.printStackTrace();
            result.put("code", 500);
            result.put("msg", "server error");
            result.put("data", null);
        }
        return result;
    }

    @PostMapping("/updateLikeCount")
    public Map<String, Object> updateLikeCount(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        try {
            Integer scenicId = null;
            if (params.get("scenicId") instanceof Integer) {
                scenicId = (Integer) params.get("scenicId");
            } else if (params.get("scenicId") instanceof String) {
                scenicId = Integer.parseInt((String) params.get("scenicId"));
            }

            if (scenicId == null || scenicId <= 0) {
                result.put("code", 400);
                result.put("msg", "invalid scenicId");
                result.put("data", 0);
                return result;
            }

            boolean success = scenicInfoService.addClickCount(scenicId);
            if (!success) {
                result.put("code", 500);
                result.put("msg", "update failed");
                result.put("data", 0);
                return result;
            }

            final Integer scenicIdFinal = scenicId;
            List<ScenicInfo> list = scenicInfoService.getAllNormalScenic();
            ScenicInfo updated = list.stream()
                    .filter(item -> scenicIdFinal.equals(item.getScenicId()))
                    .findFirst()
                    .orElse(null);

            if (updated == null) {
                result.put("code", 404);
                result.put("msg", "not found");
                result.put("data", 0);
            } else {
                result.put("code", 200);
                result.put("msg", "success");
                result.put("data", updated.getClickCount());
            }
        } catch (Exception e) {
            result.put("code", 500);
            result.put("msg", "server error");
            result.put("data", 0);
        }
        return result;
    }

    @GetMapping("/getScenicDetail")
    public Map<String, Object> getScenicDetail(@RequestParam("scenicId") Integer scenicId) {
        Map<String, Object> result = new HashMap<>();
        try {
            List<ScenicInfo> allScenic = scenicInfoService.getAllNormalScenic();
            ScenicInfo scenic = allScenic.stream()
                    .filter(item -> scenicId.equals(item.getScenicId()))
                    .findFirst()
                    .orElse(null);

            if (scenic == null) {
                result.put("code", 404);
                result.put("msg", "not found");
            } else {
                result.put("code", 200);
                result.put("msg", "success");
                result.put("data", scenic);
            }
        } catch (Exception e) {
            result.put("code", 500);
            result.put("msg", "server error");
        }
        return result;
    }
}
