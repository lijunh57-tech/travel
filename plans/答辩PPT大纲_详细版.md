# 旅游景点管理系统 - 答辩PPT详细大纲

**适用场景**：本科毕业答辩 / 课程设计答辩
**预计时长**：10-15分钟
**建议页数**：25-30页

---

## 第一部分：开场 (1-2页)

### 第1页：封面
```
┌────────────────────────────────────────┐
│                                        │
│         旅游景点管理系统                │
│                                        │
│    基于SSM框架的Web应用开发             │
│                                        │
│  答辩人：[你的姓名]                     │
│  学号：[你的学号]                       │
│  专业：[你的专业]                       │
│  指导老师：[老师姓名]                   │
│  日期：2026年X月                        │
│                                        │
└────────────────────────────────────────┘
```

### 第2页：目录
```
1. 项目背景与意义
2. 需求分析
3. 技术选型
4. 系统设计
5. 数据库设计
6. 核心功能实现
7. 系统演示
8. 项目测试
9. 总结与展望
```

---

## 第二部分：项目介绍 (5-6页)

### 第3页：项目背景
#### 1.1 行业背景
- **旅游业发展现状**：
  - 2023年中国国内旅游人次达48.9亿
  - 旅游总收入4.91万亿元
  - 数字化转型成为必然趋势

- **传统景区管理痛点**：
  - 信息更新不及时
  - 游客获取信息不便
  - 管理效率低下
  - 缺乏数据分析

#### 1.2 本项目意义
- 实现景点信息集中化管理
- 提供便捷的在线浏览体验
- 支持数据统计分析
- 提升景区管理效率

---

### 第4页：需求分析 - 业务流程图
```
                    ┌─────────────┐
                    │   用户登录   │
                    └──────┬──────┘
                           │
              ┌────────────┼────────────┐
              │            │            │
              ▼            ▼            ▼
       ┌──────────┐  ┌──────────┐  ┌──────────┐
       │ 管理员   │  │  游客    │  │  游客    │
       └────┬─────┘  └────┬─────┘  └────┬─────┘
            │             │             │
            ▼             ▼             ▼
     ┌───────────┐ ┌───────────┐ ┌───────────┐
     │景点管理   │ │浏览景点   │ │景点收藏   │
     │用户管理   │ │查看详情   │ │发表评论   │
     │评论管理   │ │路线推荐   │ │路线导航   │
     │统计分析   │ │语音讲解   │ │           │
     └───────────┘ └───────────┘ └───────────┘
```

#### 1.3 功能需求
| 角色 | 功能模块 | 具体功能 |
|------|----------|----------|
| 管理员 | 景点管理 | 增删改查、上下架、点击量统计 |
| 管理员 | 类型管理 | 景点分类管理 |
| 管理员 | 用户管理 | 用户信息查看、禁用 |
| 管理员 | 评论管理 | 评论审核、删除 |
| 管理员 | 路线管理 | 路线增删改查 |
| 管理员 | 统计分析 | 景点热度统计 |
| 游客 | 景点浏览 | 列表查看、详情查看、搜索 |
| 游客 | 互动功能 | 收藏景点、发表评论 |
| 游客 | 路线推荐 | 查看推荐路线、导航 |

---

### 第5页：非功能性需求
- **性能需求**：
  - 页面加载时间 < 3秒
  - 支持100+并发访问
  
- **安全性需求**：
  - 密码MD5加密存储
  - Session会话管理
  - 权限拦截验证
  
- **可用性需求**：
  - 界面简洁美观
  - 操作提示清晰
  - 错误处理友好

---

### 第6页：技术选型对比
| 层级 | 技术选型 | 备选方案 | 选择理由 |
|------|----------|----------|----------|
| 后端框架 | Spring + SpringMVC | Spring Boot | 经典SSM架构，学习价值高 |
| 持久层 | MyBatis | JPA / MyBatis-Plus | SQL可控，调试方便 |
| 数据库 | MySQL 8.0 | PostgreSQL / Oracle | 开源免费，文档丰富 |
| 连接池 | Druid | HikariCP | 监控功能强大 |
| 前端框架 | LayUI + jQuery | Vue / React | 轻量级，易上手 |
| 构建工具 | Maven | Gradle | 兼容性好 |
| 服务器 | Tomcat | Jetty | 主流选择 |

---

### 第7页：技术栈总结
```
┌─────────────────────────────────────────────────────────┐
│                    技术架构总览                          │
├─────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │   前端      │  │   后端      │  │   数据库    │     │
│  ├─────────────┤  ├─────────────┤  ├─────────────┤     │
│  │  LayUI      │  │  Spring     │  │  MySQL 8.0  │     │
│  │  jQuery     │  │  SpringMVC  │  │  Druid      │     │
│  │  JSP        │  │  MyBatis    │  │             │     │
│  │  CSS3       │  │  JDK 17     │  │             │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
├─────────────────────────────────────────────────────────┤
│  构建工具：Maven  |  服务器：Tomcat 7  |  开发工具：IDEA │
└─────────────────────────────────────────────────────────┘
```

---

## 第三部分：系统设计 (5-6页)

### 第8页：系统架构设计 - MVC模式
```
┌────────────────────────────────────────────────────────────┐
│                        View 层 (JSP)                       │
│  login.jsp | admin/index.jsp | visitor/index.jsp | ...    │
└────────────────────────────┬───────────────────────────────┘
                             │ Http请求
┌────────────────────────────▼───────────────────────────────┐
│                    Controller 层                           │
│  LoginController | AdminController | VisitorController |   │
│  ScenicController | CommentController | RouteController    │
└────────────────────────────┬───────────────────────────────┘
                             │ Service调用
┌────────────────────────────▼───────────────────────────────┐
│                     Service 层                             │
│  SysUserService | ScenicInfoService | VisitorCommentService│
└────────────────────────────┬───────────────────────────────┘
                             │ Mapper调用
┌────────────────────────────▼───────────────────────────────┐
│                     Mapper 层 (MyBatis)                    │
│  SysUserMapper | ScenicInfoMapper | VisitorCommentMapper   │
└────────────────────────────┬───────────────────────────────┘
                             │ SQL执行
┌────────────────────────────▼───────────────────────────────┐
│                      Database                              │
│  MySQL 8.0 (Druid连接池)                                   │
└────────────────────────────────────────────────────────────┘
```

---

### 第9页：系统架构设计 - 详细分层
```
┌─────────────────────────────────────────────────────────┐
│                    Web 层                                │
│  JSP页面 + LayUI组件 + jQuery AJAX                       │
├─────────────────────────────────────────────────────────┤
│               Controller (控制器)                        │
│  @Controller + @RequestMapping                          │
│  - 接收请求                                              │
│  - 参数校验                                              │
│  - 调用Service                                          │
│  - 返回视图/JSON                                         │
├─────────────────────────────────────────────────────────┤
│               Service (业务逻辑)                         │
│  @Service + @Transactional                              │
│  - 业务逻辑处理                                          │
│  - 事务管理                                              │
│  - 调用Mapper                                           │
├─────────────────────────────────────────────────────────┤
│               Mapper (数据访问)                          │
│  @Mapper + MyBatis XML                                  │
│  - SQL操作                                              │
│  - 结果映射                                              │
├─────────────────────────────────────────────────────────┤
│               Interceptor (拦截器)                       │
│  AuthInterceptor - 权限验证                              │
├─────────────────────────────────────────────────────────┤
│               Entity (实体类)                            │
│  SysUser | ScenicInfo | VisitorComment | RouteRecommend │
└─────────────────────────────────────────────────────────┘
```

---

### 第10页：数据库设计 - E-R图
```
        ┌──────────────┐         ┌──────────────┐
        │  sys_user    │         │ scenic_type  │
        ├──────────────┤         ├──────────────┤
        │ user_id (PK) │         │ type_id (PK) │
        │ username     │         │ type_name    │
        │ password     │         │ type_desc    │
        │ user_role    │         └──────┬───────┘
        │ real_name    │                │
        │ phone        │                │ 1:N
        └──────┬───────┘                ▼
               │                 ┌──────────────┐
               │ 1:N            │ scenic_info  │
               │                ├──────────────┤
               ▼                │ scenic_id(PK)│
        ┌──────────────┐        │ scenic_name  │
        │visitor_comment│        │ type_id (FK) │
        ├──────────────┤        │ address      │
        │comment_id(PK)│        │ ticket_price │
        │user_id (FK)  │        │ click_count  │
        │scenic_id(FK) │        │ status       │
        │content       │        └──────┬───────┘
        │create_time   │               │
        └──────────────┘               │ N:N
                                       ▼
                              ┌──────────────────┐
                              │ travel_route     │
                              ├──────────────────┤
                              │ route_id (PK)    │
                              │ route_name       │
                              │ route_desc       │
                              │ duration         │
                              │ difficulty       │
                              └──────────────────┘
```

---

### 第11页：数据库表结构
#### 1. sys_user (系统用户表)
| 字段名 | 类型 | 说明 | 约束 |
|--------|------|------|------|
| user_id | INT | 用户ID | PK, AUTO_INCREMENT |
| username | VARCHAR(50) | 用户名 | UNIQUE, NOT NULL |
| password | VARCHAR(100) | 密码(MD5) | NOT NULL |
| real_name | VARCHAR(50) | 真实姓名 | |
| phone | VARCHAR(20) | 手机号 | |
| user_role | TINYINT | 角色:0游客/1管理员 | NOT NULL, DEFAULT 0 |
| create_time | TIMESTAMP | 创建时间 | |

#### 2. scenic_info (景点信息表)
| 字段名 | 类型 | 说明 | 约束 |
|--------|------|------|------|
| scenic_id | INT | 景点ID | PK, AUTO_INCREMENT |
| scenic_name | VARCHAR(100) | 景点名称 | NOT NULL |
| type_id | INT | 类型ID | FK → scenic_type |
| address | VARCHAR(200) | 地址 | NOT NULL |
| opening_hours | VARCHAR(100) | 开放时间 | |
| ticket_price | DECIMAL(10,2) | 门票价格 | DEFAULT 0 |
| scenic_desc | TEXT | 景点描述 | |
| scenic_img | VARCHAR(500) | 封面图片 | |
| audio_url | VARCHAR(500) | 语音讲解 | |
| nav_url | VARCHAR(500) | 导航链接 | |
| click_count | INT | 点击量 | DEFAULT 0 |
| status | TINYINT | 状态:0下架/1正常 | DEFAULT 1 |

#### 3. visitor_comment (评论表)
| 字段名 | 类型 | 说明 | 约束 |
|--------|------|------|------|
| comment_id | INT | 评论ID | PK, AUTO_INCREMENT |
| user_id | INT | 用户ID | FK → sys_user |
| scenic_id | INT | 景点ID | FK → scenic_info |
| content | TEXT | 评论内容 | NOT NULL |
| rating | INT | 评分1-5 | |
| create_time | TIMESTAMP | 评论时间 | |

---

### 第12页：核心功能流程图
#### 登录流程
```
┌────────────┐     ┌────────────┐     ┌────────────┐
│  输入账号   │────▶│  后台验证   │────▶│  权限判断   │
│  密码类型   │     │  MD5加密   │     │  角色匹配   │
└────────────┘     └────────────┘     └─────┬──────┘
                                            │
                    ┌───────────────────────┼───────────────────────┐
                    │                       │                       │
                    ▼                       ▼                       ▼
             ┌────────────┐          ┌────────────┐          ┌────────────┐
             │ 管理员     │          │ 游客       │          │ 登录失败   │
             │ /admin/    │          │ /visitor/  │          │ 返回登录页 │
             │ index      │          │ index      │          │ 提示错误   │
             └────────────┘          └────────────┘          └────────────┘
```

#### 景点浏览流程
```
┌────────────┐     ┌────────────┐     ┌────────────┐     ┌────────────┐
│  游客首页   │────▶│  AJAX请求  │────▶│  Service   │────▶│  Mapper    │
│  加载景点   │     │  加载列表  │     │  业务处理  │     │  SQL查询   │
└────────────┘     └────────────┘     └────────────┘     └─────┬──────┘
                                                                  │
                    ┌─────────────────────────────────────────────┘
                    ▼
             ┌────────────┐     ┌────────────┐
             │  返回JSON  │────▶│  前端渲染  │
             │  景点列表  │     │  卡片展示  │
             └────────────┘     └────────────┘
```

---

## 第四部分：核心代码实现 (5-6页)

### 第13页：登录功能实现 - Controller
```java
@Controller
public class LoginController {

    @Autowired
    private SysUserService sysUserService;

    /**
     * 处理登录请求
     */
    @PostMapping("/login")
    public String loginForm(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam Integer type,  // 0-游客 1-管理员
            Model model,
            HttpSession session) {
        
        // 1. 参数校验
        if (username == null || password == null) {
            model.addAttribute("msg", "用户名和密码不能为空");
            return "login";
        }

        // 2. 查询用户
        SysUser user = sysUserService.queryUserInfoByNameAndPassword(username, password);
        if (user == null) {
            model.addAttribute("msg", "用户名或密码错误");
            return "login";
        }

        // 3. 验证用户类型
        if (!user.getUserRole().equals(type)) {
            model.addAttribute("msg", "用户类型不匹配");
            return "login";
        }

        // 4. 存入Session
        session.setAttribute("loginUser", user);
        session.setAttribute("username", user.getUsername());

        // 5. 页面跳转
        return type == 1 ? "redirect:/admin/index" : "redirect:/visitor/index";
    }
}
```

**讲解要点**：
- @Controller注解标识这是一个控制器
- @RequestParam接收表单参数
- Session存储用户信息实现会话跟踪
- 根据用户类型跳转到不同首页

---

### 第14页：登录功能实现 - Service
```java
@Service
public class SysUserServiceImpl implements SysUserService {

    @Autowired
    private SysUserMapper sysUserMapper;

    @Override
    public SysUser queryUserInfoByNameAndPassword(String username, String password) {
        // 密码MD5加密
        String md5Password = MD5Util.getMD5(password);
        // 查询用户
        SysUser user = new SysUser();
        user.setUsername(username);
        user.setPassword(md5Password);
        return sysUserMapper.queryUserInfoByNameAndPassword(user);
    }
}
```

**讲解要点**：
- @Service注解标识业务层
- 密码使用MD5加密保证安全性
- 调用Mapper层执行数据库操作

---

### 第15页：权限拦截器实现
```java
public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, 
                            HttpServletResponse response, 
                            Object handler) throws Exception {
        
        // 1. 放行登录、注册、静态资源
        if (isPublicPath(request)) {
            return true;
        }

        // 2. 获取Session中的用户
        HttpSession session = request.getSession();
        SysUser user = (SysUser) session.getAttribute("loginUser");

        // 3. 判断是否登录
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        // 4. 管理员路径权限校验
        if (isAdminPath(request) && user.getUserRole() != 1) {
            response.sendRedirect(request.getContextPath() + "/visitor/index");
            return false;
        }

        return true;
    }
}
```

**讲解要点**：
- HandlerInterceptor接口实现拦截
- preHandle在请求处理前执行
- 放行公共路径，拦截需认证路径
- 管理员路径二次权限校验

---

### 第16页：景点浏览功能实现
```java
@PostMapping("/visitor/loadScenicList")
@ResponseBody
public ApiResult loadScenicList() {
    // 1. 查询所有正常状态的景点
    List<ScenicInfo> scenicList = scenicInfoService.queryAllNormalScenic();
    
    // 2. 按点击量降序排序（热门推荐）
    scenicList.sort((a, b) -> b.getClickCount() - a.getClickCount());
    
    // 3. 返回JSON
    return ApiResult.success(scenicList);
}

/**
 * 增加景点点击量
 */
@PostMapping("/visitor/addClickCount")
@ResponseBody
public ApiResult addClickCount(@RequestParam Integer scenicId) {
    scenicInfoService.incrementClickCount(scenicId);
    return ApiResult.success();
}
```

**讲解要点**：
- @ResponseBody返回JSON数据
- AJAX实现无刷新加载
- 点击量统计实现热门推荐

---

### 第17页：MyBatis SQL映射
```xml
<!-- 查询所有正常状态的景点 -->
<select id="queryAllNormalScenic" resultMap="scenicResultMap">
    SELECT s.*, t.type_name
    FROM scenic_info s
    LEFT JOIN scenic_type t ON s.type_id = t.type_id
    WHERE s.status = 1
    ORDER BY s.click_count DESC
</select>

<!-- 增加景点点击量 -->
<update id="incrementClickCount">
    UPDATE scenic_info 
    SET click_count = click_count + 1 
    WHERE scenic_id = #{scenicId}
</update>

<!-- 根据用户名密码查询用户 -->
<select id="queryUserInfoByNameAndPassword" resultMap="userResultMap">
    SELECT * FROM sys_user 
    WHERE username = #{username} 
    AND password = #{password}
</select>
```

**讲解要点**：
- LEFT JOIN关联查询
- ORDER BY实现排序
- 自增实现点击量统计

---

## 第五部分：系统演示 (4-5页)

### 第18页：演示 - 登录页面
- **截图内容**：登录页面完整截图
- **功能说明**：
  - 用户名/密码输入
  - 角色选择（管理员/游客）
  - 登录按钮
- **测试账号**：
  - 管理员：admin / 123456
  - 游客：visitor1 / 123456

---

### 第19页：演示 - 游客首页
- **截图内容**：游客首页景点列表
- **功能说明**：
  - 热门景点卡片展示
  - 景点名称、地址、门票价格
  - 点击量显示
  - 收藏按钮

---

### 第20页：演示 - 管理员后台
- **截图内容**：管理员仪表盘
- **功能说明**：
  - 统计数据卡片（用户数、景点数、评论数）
  - 快捷导航菜单
  - 退出登录

---

### 第21页：演示 - 景点管理
- **截图内容**：景点管理列表页
- **功能说明**：
  - LayUI表格展示
  - 分页功能
  - 搜索筛选
  - 新增/编辑/删除操作

---

## 第六部分：项目特色与测试 (3-4页)

### 第22页：项目特色与创新点
1. **双角色权限管理**
   - 管理员/游客分离
   - 权限拦截器实现
   
2. **热门景点推荐**
   - 基于点击量智能排序
   - 实时更新

3. **旅游路线规划**
   - 路线+景点关联
   - 导航链接集成

4. **多媒体支持**
   - 语音讲解播放
   - 图片展示

5. **数据统计分析**
   - 景点热度统计
   - ECharts图表展示

---

### 第23页：项目测试
#### 测试环境
- 操作系统：Windows 11
- JDK：17
- MySQL：8.0
- 浏览器：Chrome / Edge

#### 功能测试
| 测试模块 | 测试用例 | 测试结果 |
|----------|----------|----------|
| 登录功能 | 管理员登录 | ✅ 通过 |
| 登录功能 | 游客登录 | ✅ 通过 |
| 登录功能 | 错误密码 | ✅ 通过 |
| 景点浏览 | 加载景点列表 | ✅ 通过 |
| 景点浏览 | 增加点击量 | ✅ 通过 |
| 景点管理 | 新增景点 | ✅ 通过 |
| 景点管理 | 删除景点 | ✅ 通过 |
| 评论功能 | 发表评论 | ✅ 通过 |
| 权限拦截 | 未登录访问 | ✅ 通过 |

---

### 第24页：遇到的问题与解决方案
| 问题 | 现象 | 解决方案 |
|------|------|----------|
| 中文乱码 | 页面显示乱码 | 数据库UTF8MB4，页面charset=utf-8 |
| Session失效 | 登录后跳转404 | 检查web.xml中session-config配置 |
| 静态资源404 | CSS/JS无法加载 | springmvc.xml配置静态资源放行 |
| 权限拦截过度 | 静态资源被拦截 | 拦截器中放行/css、/js、/images路径 |
| 点击量不更新 | 刷新后点击量不变 | 检查incrementClickCount SQL |
| 角色跳转错误 | 游客进入管理后台 | 拦截器增加角色校验逻辑 |

---

## 第七部分：总结 (2-3页)

### 第25页：项目总结
#### 完成的工作
- ✅ 需求分析与设计
- ✅ 数据库搭建（7张表，13个景点数据）
- ✅ 核心功能开发（登录、景点、评论、路线）
- ✅ 前后端联调测试
- ✅ 文档整理

#### 掌握的技能
- SSM框架整合开发
- MyBatis ORM映射
- LayUI前端组件使用
- 数据库设计与优化
- Git版本控制

---

### 第26页：不足与展望
#### 不足之处
- 移动端适配不完善
- 缺少在线预约功能
- 支付功能未集成
- 实时聊天未实现

#### 改进方向
- 响应式布局优化
- 预约管理系统
- 在线支付功能
- 智能推荐算法
- 移动端APP开发

---

### 第27页：致谢
```
感谢指导老师的悉心教导
感谢同学们的帮助支持
感谢开源社区的贡献

谢谢大家！
```

---

## 附录：答辩常见问题准备

### Q1: 为什么选择SSM而不是Spring Boot？
- 答：SSM是经典架构，更适合学习理解底层原理
- Spring Boot是对SSM的封装，学习SSM有助于理解Spring Boot

### Q2: 如何保证密码安全？
- 答：使用MD5加密存储，MD5是不可逆加密
- 实际生产中可使用BCrypt或盐值加密

### Q3: 如何处理高并发？
- 答：使用Druid连接池管理数据库连接
- 可后续引入Redis缓存、CDN加速

### Q4: 拦截器和过滤器的区别？
- 答：过滤器是Servlet规范，拦截器是Spring框架
- 过滤器在Servlet之前执行，拦截器在Controller之前执行

### Q5: 项目亮点是什么？
- 答：双角色权限管理、热门景点推荐、旅游路线规划、语音讲解功能

---

## PPT制作建议

### 配色方案
- 主色：蓝色 #1E90FF
- 辅色：浅蓝 #E6F3FF
- 背景：白色 #FFFFFF
- 文字：深灰 #333333

### 字体建议
- 标题：微软雅黑 Bold 36pt
- 副标题：微软雅黑 24pt
- 正文：微软雅黑 18pt
- 代码：Consolas 14pt

### 演示技巧
1. 重点演示核心功能（登录、景点浏览）
2. 代码只展示关键逻辑
3. 多用截图说明实际效果
4. 语速适中，注意与评委眼神交流
5. 准备笔记本电脑应对提问