系统功能根据提供的项目文档和目录结构，我对当前系统的功能完成情况、待完善模块以及MVC各层整合关系进行了系统梳理，形成以下总结文档。

---

# 旅游景点导游系统功能模块完成情况与架构整合文档

## 一、项目概述
本项目基于 **Spring + SpringMVC + MyBatis (SSM)** 架构开发，实现了管理员与游客的双角色登录、权限分流、景点浏览、管理员基础管理等核心功能。数据库包含6张核心表，前端采用LayUI + JSP。目前已搭建起完整框架，但部分业务模块仍需完善。

---

## 二、已实现功能模块（按MVC层次划分）

### 2.1 控制层（Controller）与对应功能

| Controller          | 请求路径                      | 已实现功能                                                                 | 依赖的Service                |
|---------------------|-------------------------------|----------------------------------------------------------------------------|------------------------------|
| **LoginController** | `/loginIn`                    | 处理登录请求：校验用户名/密码，根据`user_role`跳转至管理员或游客首页       | `SysUserService`             |
|                     | `/logout`                     | 退出登录，清空Session并重定向至登录页                                      | -                            |
|                     | `/`                           | 根路径映射到登录页                                                          | -                            |
| **AdminController** | `/admin/index`                | 管理员首页展示（含欢迎信息、统计卡片、最近访问记录表格）                   | 可能调用`SysUserService`?    |
|                     | `/adminAll`                   | 分页查询所有管理员（用于adminIndex.jsp表格）                                | `SysUserService`             |
|                     | `/addAdminSubmit`             | 新增管理员提交（adminAdd.jsp表单）                                          | `SysUserService`             |
|                     | `/deleteAdminByIds`           | 批量删除管理员                                                              | `SysUserService`             |
|                     | `/queryAdminById`             | 根据ID查询单个管理员（用于修改密码页面）                                    | `SysUserService`             |
|                     | `/updatePwdSubmit`            | 修改管理员密码                                                              | `SysUserService`             |
| **VisitorController** | `/visitor/index`            | 游客首页展示（景点卡片列表、搜索筛选）                                      | `ScenicInfoService`          |
|                     | `/visitor/loadScenicList`     | AJAX接口：获取所有正常状态景点列表（含类型名称）                            | `ScenicInfoService`          |
|                     | `/visitor/addClickCount`      | AJAX接口：增加景点点击量                                                    | `ScenicInfoService`          |
|                     | `/visitor/logout`             | 游客退出登录                                                                | -                            |
| **ScenicController** | 未发现明确接口                | 可能预留用于景点管理（增删改查），但当前页面中对应功能尚未对接后端          | -                            |

> 注：`AdminController`中管理员管理功能完整，包含增删改查及密码修改，对应页面为`adminIndex.jsp`、`adminAdd.jsp`、`updateAdmin.jsp`。

### 2.2 服务层（Service）接口与实现

| Service接口                | 实现类                      | 核心方法                                                                 | 依赖的Mapper              |
|----------------------------|-----------------------------|--------------------------------------------------------------------------|---------------------------|
| `SysUserService`           | `SysUserServiceImpl`        | `login(String username, String password)`：登录验证（密码MD5加密）      | `SysUserMapper`           |
|                            |                             | `queryAllAdmin()`：查询所有管理员                                        |                           |
|                            |                             | `addAdmin(SysUser user)`：新增管理员                                     |                           |
|                            |                             | `deleteAdminByIds(List<Integer> ids)`：批量删除                          |                           |
|                            |                             | `queryAdminById(int id)`：根据ID查询                                     |                           |
|                            |                             | `updatePassword(int id, String newPwd)`：修改密码                        |                           |
| `ScenicInfoService`        | `ScenicInfoServiceImpl`     | `getAllNormalScenic()`：获取所有正常状态景点（关联类型名称）             | `ScenicInfoMapper`        |
|                            |                             | `addClickCount(int scenicId)`：增加景点点击量                            |                           |

### 2.3 持久层（Mapper）与实体映射

| Mapper接口            | 对应XML文件                 | 主要SQL操作                                                                 | 实体类          |
|-----------------------|-----------------------------|-----------------------------------------------------------------------------|-----------------|
| `SysUserMapper`       | `SysUserMapper.xml`         | `queryUserInfoByNameAndPassword`（登录）、`queryAllAdmin`、`insert`、`deleteByIds`、`selectById`、`updatePassword` | `SysUser`       |
| `ScenicInfoMapper`    | `ScenicInfoMapper.xml`      | `queryAllNormalScenic`（多表关联查询景点与类型）、`incrementClickCount`     | `ScenicInfo`    |

### 2.4 视图层（JSP）页面

| 页面路径                                     | 功能描述                                                       | 状态       |
|----------------------------------------------|----------------------------------------------------------------|------------|
| `/WEB-INF/jsp/login.jsp`                     | 登录页（用户名/密码/角色选择）                                 | 已完成     |
| `/WEB-INF/jsp/admin/index.jsp`               | 管理员首页（控制面板、统计卡片、访问记录表格）                 | 已完成（静态数据） |
| `/WEB-INF/jsp/admin/adminIndex.jsp`          | 管理员管理列表页（LayUI表格展示管理员，支持增删改）            | 已完成（动态数据） |
| `/WEB-INF/jsp/admin/adminAdd.jsp`            | 新增管理员表单页（弹窗形式）                                   | 已完成     |
| `/WEB-INF/jsp/admin/updateAdmin.jsp`         | 修改密码表单页（弹窗形式）                                     | 已完成     |
| `/WEB-INF/jsp/admin/scenic.jsp`               | 景点管理（当前为“开发中”占位，待完善）                         | 待完善     |
| `/WEB-INF/jsp/admin/user.jsp`                  | 用户管理（静态表格，无后端交互）                               | 待完善     |
| `/WEB-INF/jsp/admin/statistics.jsp`            | 数据统计（静态ECharts图表，无真实数据）                        | 待完善     |
| `/WEB-INF/jsp/admin/settings.jsp`              | 系统设置（静态表单，保存为模拟提示）                           | 待完善     |
| `/WEB-INF/jsp/admin/help.jsp`                   | 帮助中心（静态页面）                                           | 已完成     |
| `/WEB-INF/jsp/visitor/index.jsp`               | 游客首页（动态景点卡片、搜索筛选、详情弹窗、试听）             | 已完成（功能完整） |

---

## 三、待完善功能模块清单

### 3.1 管理员端待完善功能

| 模块         | 具体功能需求                                                                 | 当前状态                     | 优先级 |
|--------------|------------------------------------------------------------------------------|------------------------------|--------|
| **景点管理** | 景点增删改查（含图片/音频上传）、上下架、分类筛选、详情查看                   | 页面占位，无后端接口         | 高     |
| **用户管理** | 普通用户（游客）的增删改查、禁用/启用、角色修改                               | 静态表格，无后端             | 高     |
| **路线管理** | 推荐路线的增删改查、路线与景点的关联设置、顺序调整                             | 数据库表已建，但无任何页面   | 中     |
| **数据统计** | 对接真实数据（访问量、用户增长、景点热度等），动态渲染ECharts图表             | 静态模拟数据                 | 中     |
| **系统设置** | 配置项持久化存储（如网站名称、密码策略等），而非仅前端模拟                     | 静态表单，无存储             | 低     |
| **权限拦截** | 未登录用户禁止访问管理员/游客首页，拦截器`AuthInterceptor`需要完善配置        | 可能已实现？需验证           | 高     |

### 3.2 游客端待完善功能

| 模块         | 具体功能需求                                                                 | 当前状态                     | 优先级 |
|--------------|------------------------------------------------------------------------------|------------------------------|--------|
| **用户注册** | 游客自助注册（手机号/邮箱）                                                  | 未实现                       | 中     |
| **景点搜索** | 按名称、地址、类型等多条件搜索                                               | 已实现前端过滤（基于已加载数据），但无后端分页搜索 | 低     |
| **景点详情** | 独立详情页（非弹窗），展示更详细信息、多张图片、游客评价等                   | 仅弹窗                       | 低     |
| **路线推荐** | 查看推荐路线列表、路线详情（含地图导航）                                     | 未实现                       | 中     |
| **评价系统** | 游客对景点评分、写文字评价、查看他人评价                                     | 未实现                       | 中     |

---

## 四、MVC各层整合关系详解

### 4.1 登录流程（LoginController → SysUserService → SysUserMapper）

```
前端登录表单提交 → LoginController.loginIn()
    ↓
调用 SysUserService.login(username, password)  // 密码MD5加密后比对
    ↓
SysUserServiceImpl 调用 SysUserMapper.queryUserInfoByNameAndPassword()
    ↓
Mapper XML 执行 SQL: SELECT * FROM sys_user WHERE username=#{username} AND password=#{password}
    ↓
返回 SysUser 对象 → 判断 user_role → 跳转至 /admin/index 或 /visitor/index
```

### 4.2 游客景点浏览流程（VisitorController → ScenicInfoService → ScenicInfoMapper）

```
游客首页加载时 AJAX 请求 /visitor/loadScenicList
    ↓
VisitorController.loadScenicList() 调用 ScenicInfoService.getAllNormalScenic()
    ↓
ScenicInfoServiceImpl 调用 ScenicInfoMapper.queryAllNormalScenic()
    ↓
Mapper XML 执行多表关联查询：
    SELECT s.*, t.type_name FROM scenic_info s
    LEFT JOIN scenic_type t ON s.type_id = t.type_id
    WHERE s.status = 1
    ↓
返回 List<ScenicInfo>（包含 typeName 属性）→ 封装为 JSON 响应
    ↓
前端渲染景点卡片
```

### 4.3 管理员管理流程（AdminController → SysUserService → SysUserMapper）

以“查询管理员列表”为例：
```
adminIndex.jsp 加载时，LayUI 表格请求 /adminAll
    ↓
AdminController.adminAll() 调用 SysUserService.queryAllAdmin()
    ↓
SysUserServiceImpl 调用 SysUserMapper.queryAllAdmin()
    ↓
Mapper XML 执行 SQL: SELECT * FROM sys_user WHERE user_role = 1  // 假设管理员角色为1
    ↓
返回 List<SysUser> → 表格渲染
```

新增、删除、修改密码流程类似，均通过对应的Service方法调用Mapper完成。

### 4.4 未整合部分

- **ScenicController**：当前项目中存在此类，但未发现实际使用的接口。推测原计划用于管理员景点管理，但尚未实现，需后续开发。
- **景点管理页面（scenic.jsp）**：目前为占位，需将表单提交对接至ScenicController中的接口（如 `/admin/scenic/add`, `/admin/scenic/update`, `/admin/scenic/delete` 等）。
- **用户管理页面（user.jsp）**：需对接新的Controller（如 `AdminUserController`）或复用`AdminController`，实现对普通用户（`user_role=0`）的增删改查。

---

## 五、数据库表与实体映射关系

| 表名                 | 对应实体类     | 关键字段映射                                                                 | 备注                         |
|----------------------|----------------|------------------------------------------------------------------------------|------------------------------|
| `sys_user`           | `SysUser`      | `user_id`, `username`, `password`, `real_name`, `phone`, `user_role`        | 已完整映射                   |
| `scenic_info`        | `ScenicInfo`   | `scenic_id`, `scenic_name`, `type_id`, `address`, `opening_hours`, `ticket_price`, `scenic_desc`, `audio_url`, `scenic_img`, `click_count`, `status` | 已完整映射                   |
| `scenic_type`        | 未创建实体？   | `type_id`, `type_name`, `type_desc`                                          | 可在`ScenicInfo`中通过关联查询获取`typeName` |
| `route_recommend`    | 未创建实体     | 所有字段                                                                     | 待开发                       |
| `route_scenic_rel`   | 未创建实体     | 所有字段                                                                     | 待开发                       |
| `visitor_comment`    | 未创建实体     | 所有字段                                                                     | 待开发                       |

> 注：`scenic_type`虽无独立实体，但在`ScenicInfoMapper`的查询中已通过JOIN获取其`type_name`，功能上满足需求。

---

## 六、总结

当前系统已成功搭建SSM框架，实现了**登录认证、权限分流、游客景点浏览、管理员基础管理**四大核心功能。管理员端的**管理员管理**（自身维护）功能完整，游客端**景点列表展示、详情弹窗、点击量统计、语音试听**均已就绪。

待完善部分主要集中在**景点管理、用户管理、路线管理、数据统计**等业务模块，以及游客端的**注册、评价、路线推荐**等扩展功能。后续开发应优先完成管理员端的景点管理和用户管理，这两项是系统运营的基础。

MVC各层职责清晰，接口与实现对应明确，扩展新功能时只需按规范添加Controller、Service及Mapper即可。