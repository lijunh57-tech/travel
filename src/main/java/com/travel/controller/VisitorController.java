package com.travel.controller;

import com.travel.common.ApiResult;
import com.travel.entity.ScenicInfo;
import com.travel.entity.SysUser;
import com.travel.service.ScenicInfoService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/visitor")
public class VisitorController {

    @Resource
    private ScenicInfoService scenicInfoService;

    /**
     * 游客首页 - 修复映射
     * 支持多个URL路径：/visitor, /visitor/, /visitor/index
     */
    @GetMapping({"", "/", "/index"})
    public String visitorIndex(HttpSession session, Model model) {
        // 校验登录态
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        // 验证用户类型
        if (loginUser.getUserRole() != 0 && loginUser.getUserRole() != 1) {
            return "redirect:/login";
        }

        // 传递登录用户信息到页面
        model.addAttribute("username", loginUser.getUsername());
        model.addAttribute("userRole", loginUser.getUserRole());
        return "visitor/index";
    }

    /**
     * 加载景点列表（AJAX接口）
     */
    @GetMapping("/scenic/list")
    @ResponseBody
    public ApiResult loadScenicList() {
        try {
            List<ScenicInfo> scenicList = scenicInfoService.getAllNormalScenic();
            return ApiResult.success(scenicList).addExtra("count", scenicList.size());
        } catch (Exception e) {
            return ApiResult.error("加载景点失败：" + e.getMessage());
        }
    }

    /**
     * 根据ID获取景点详情
     */
    @GetMapping("/scenic/{id}")
    @ResponseBody
    public ApiResult getScenicDetail(@PathVariable Integer id) {
        try {
            ScenicInfo scenic = scenicInfoService.getScenicById(id);
            if (scenic == null) {
                return ApiResult.notFound("景点不存在");
            }
            return ApiResult.success(scenic);
        } catch (Exception e) {
            return ApiResult.error("获取景点详情失败：" + e.getMessage());
        }
    }

    /**
     * 新增景点点击量（AJAX接口）
     */
    @PostMapping("/scenic/{id}/click")
    @ResponseBody
    public ApiResult addClickCount(@PathVariable Integer id) {
        try {
            boolean success = scenicInfoService.addClickCount(id);
            if (success) {
                return ApiResult.success("点击量更新成功");
            } else {
                return ApiResult.error("点击量更新失败");
            }
        } catch (Exception e) {
            return ApiResult.error("更新点击量异常：" + e.getMessage());
        }
    }

    @PostMapping("/searchScenic")
    @ResponseBody
    public ApiResult searchScenic(String keyword, Integer typeId) {
        // 使用 getScenicByPage 但不分页，设置大 limit
        List<ScenicInfo> list = scenicInfoService.getScenicByPage(keyword, typeId, 1, 1000);
        return ApiResult.success(list);
    }



    /**
     * 获取景点类型列表
     */
    @GetMapping("/scenic/types")
    @ResponseBody
    public ApiResult getScenicTypes() {
        try {
            // 这里需要先实现获取景点类型的方法
            // List<ScenicType> types = scenicInfoService.getAllScenicTypes();
            // return ApiResult.success(types);
            return ApiResult.error("功能待实现");
        } catch (Exception e) {
            return ApiResult.error("获取景点类型失败：" + e.getMessage());
        }
    }

    /**
     * 收藏景点
     */
    @PostMapping("/collection/add")
    @ResponseBody
    public ApiResult addCollection(@RequestParam Integer scenicId, HttpSession session) {
        try {
            SysUser user = (SysUser) session.getAttribute("loginUser");
            if (user == null) {
                return ApiResult.unauthorized("请先登录");
            }
            
            // 这里需要先实现收藏功能
            // boolean success = collectionService.addCollection(user.getUserId(), scenicId);
            // if (success) {
            //     return ApiResult.success("收藏成功");
            // } else {
            //     return ApiResult.error("收藏失败");
            // }
            return ApiResult.success("收藏功能待实现 (景点ID: " + scenicId + ")");
        } catch (Exception e) {
            return ApiResult.error("收藏失败：" + e.getMessage());
        }
    }

    /**
     * 取消收藏
     */
    @PostMapping("/collection/remove")
    @ResponseBody
    public ApiResult removeCollection(@RequestParam Integer scenicId, HttpSession session) {
        try {
            SysUser user = (SysUser) session.getAttribute("loginUser");
            if (user == null) {
                return ApiResult.unauthorized("请先登录");
            }
            
            // 这里需要先实现取消收藏功能
            // boolean success = collectionService.removeCollection(user.getUserId(), scenicId);
            // if (success) {
            //     return ApiResult.success("取消收藏成功");
            // } else {
            //     return ApiResult.error("取消收藏失败");
            // }
            return ApiResult.success("取消收藏功能待实现 (景点ID: " + scenicId + ")");
        } catch (Exception e) {
            return ApiResult.error("取消收藏失败：" + e.getMessage());
        }
    }

    /**
     * 获取用户收藏列表
     */
    @GetMapping("/collection/list")
    @ResponseBody
    public ApiResult getCollectionList(HttpSession session) {
        try {
            SysUser user = (SysUser) session.getAttribute("loginUser");
            if (user == null) {
                return ApiResult.unauthorized("请先登录");
            }
            
            // 这里需要先实现获取收藏列表功能
            // List<ScenicInfo> collectionList = collectionService.getUserCollection(user.getUserId());
            // return ApiResult.success(collectionList);
            return ApiResult.success("收藏列表功能待实现");
        } catch (Exception e) {
            return ApiResult.error("获取收藏列表失败：" + e.getMessage());
        }
    }

    /**
     * 检查是否已收藏
     */
    @GetMapping("/collection/check")
    @ResponseBody
    public ApiResult checkCollection(@RequestParam Integer scenicId, HttpSession session) {
        try {
            SysUser user = (SysUser) session.getAttribute("loginUser");
            if (user == null) {
                return ApiResult.success(false);
            }
            
            // 这里需要先实现检查收藏功能
            // boolean isCollected = collectionService.isCollected(user.getUserId(), scenicId);
            // return ApiResult.success(isCollected);
            return ApiResult.success(false);
        } catch (Exception e) {
            return ApiResult.error("检查收藏状态失败：" + e.getMessage());
        }
    }

    @GetMapping("/statistics")
    @ResponseBody
    public ApiResult getStatistics() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalScenic", scenicInfoService.getScenicCount(null, null));
        stats.put("totalClick", scenicInfoService.getTotalClickCount());
        // 其他统计...
        return ApiResult.success(stats);
    }

    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
