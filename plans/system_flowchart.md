# 旅游景点管理系统 - 系统整体架构流程图

## 1. 系统整体流程图

```mermaid
flowchart TB
    subgraph Client["客户端层"]
        Browser[浏览器]
    end

    subgraph WebServer["Web服务层"]
        Dispatcher[DispatcherServlet<br/>前端控制器]
        Interceptor[AuthInterceptor<br/>登录拦截器]
    end

    subgraph Controller["控制层 Controller"]
        Login[LoginController<br/>登录控制器]
        Admin[AdminController<br/>管理员控制器]
        Visitor[VisitorController<br/>游客控制器]
        Scenic[ScenicController<br/>景点控制器]
        Route[RouteController<br/>路线控制器]
        Comment[CommentController<br/>评论控制器]
    end

    subgraph Service["业务层 Service"]
        SysUserService[SysUserService<br/>用户服务]
        ScenicService[ScenicInfoService<br/>景点服务]
        RouteService[RouteRecommendService<br/>路线服务]
        CommentService[VisitorCommentService<br/>评论服务]
    end

    subgraph Mapper["持久层 Mapper"]
        SysUserMapper[SysUserMapper]
        ScenicMapper[ScenicInfoMapper]
        RouteMapper[RouteRecommendMapper]
        CommentMapper[VisitorCommentMapper]
    end

    subgraph Database["数据库层"]
        MySQL[(MySQL<br/>travel数据库)]
    end

    subgraph View["视图层"]
        LoginJSP[login.jsp<br/>登录页]
        AdminJSP[admin/index.jsp<br/>管理员首页]
        VisitorJSP[visitor/index.jsp<br/>游客首页]
    end

    Browser -->|HTTP请求| Dispatcher
    Dispatcher --> Interceptor
    Interceptor -->|验证通过| Login
    Interceptor -->|验证通过| Admin
    Interceptor -->|验证通过| Visitor

    Login -->|登录成功| SysUserService
    SysUserService --> SysUserMapper
    SysUserMapper --> MySQL

    Admin -->|业务请求| ScenicService
    Admin -->|业务请求| RouteService
    Admin -->|业务请求| CommentService
    Admin -->|业务请求| SysUserService

    Visitor -->|查询景点| ScenicService
    Visitor -->|查询路线| RouteService
    Visitor -->|评论| CommentService

    ScenicService --> ScenicMapper
    RouteService --> RouteMapper
    CommentService --> CommentMapper

    ScenicMapper --> MySQL
    RouteMapper --> MySQL
    CommentMapper --> MySQL

    Login -->|跳转| LoginJSP
    Admin -->|跳转| AdminJSP
    Visitor -->|跳转| VisitorJSP
```

## 2. 用户登录与权限分流流程

```mermaid
flowchart TD
    Start([用户访问系统]) --> LoginPage{访问登录页?}
    
    LoginPage -->|是| ShowLogin[显示login.jsp<br/>登录页面]
    ShowLogin --> Input[用户输入用户名<br/>密码 用户类型]
    Input --> Submit[提交登录表单]
    
    LoginPage -->|否| CheckSession{已登录?}
    CheckSession -->|是| CheckRole{判断用户角色}
    CheckSession -->|否| RedirectLogin[重定向到登录页]
    
    Submit --> Validate[LoginController处理<br/>调用SysUserService<br/>验证用户名密码]
    Validate --> UserExist{用户存在?}
    UserExist -->|否| ShowError[显示错误信息<br/>返回登录页]
    UserExist -->|是| CheckType{角色匹配?}
    CheckType -->|否| ShowTypeError[显示用户类型<br/>不匹配错误]
    CheckType -->|是| SetSession[设置Session<br/>loginUser/username/userId]
    
    SetSession --> RoleBranch{userRole}
    
    RoleBranch -->|1 管理员| AdminIndex[redirect:/admin/index<br/>跳转管理员首页]
    RoleBranch -->|0 游客| VisitorIndex[redirect:/visitor/index<br/>跳转游客首页]
    
    CheckRole -->|1| AdminPage[进入管理员后台]
    CheckRole -->|0| VisitorPage[进入游客首页]
    
    AdminPage --> AdminFunc[管理员功能模块]
    VisitorPage --> VisitorFunc[游客功能模块]
    
    AdminFunc --> Logout1[退出登录]
    VisitorFunc --> Logout2[退出登录]
    
    Logout1 --> ClearSession1[清空Session<br/>重定向到登录页]
    Logout2 --> ClearSession2[清空Session<br/>重定向到登录页]
    
    ClearSession1 --> Start
    ClearSession2 --> Start
```

## 3. 管理员功能模块流程

```mermaid
flowchart TB
    subgraph AdminFunc["管理员功能模块"]
        direction TB
        A1[仪表盘/Dashboard]
        A2[景点管理]
        A3[景点类型管理]
        A4[用户管理]
        A5[路线管理]
        A6[评论管理]
        A7[统计分析]
        A8[系统设置]
    end
    
    A1 -->|查看| Dashboard[数据统计<br/>热门景点<br/>用户统计]
    
    A2 -->|CRUD| ScenicMgmt[景点管理]
    ScenicMgmt -->|列表| ScenicList[查询景点列表]
    ScenicMgmt -->|新增| ScenicAdd[新增景点]
    ScenicMgmt -->|编辑| ScenicEdit[编辑景点]
    ScenicMgmt -->|删除| ScenicDelete[删除/下架景点]
    
    A3 -->|CRUD| TypeMgmt[景点类型管理]
    TypeMgmt -->|自然景观| NatureType
    TypeMgmt -->|人文古迹| CultureType
    TypeMgmt -->|休闲娱乐| LeisureType
    
    A4 -->|CRUD| UserMgmt[用户管理]
    UserMgmt -->|查询| UserList[用户列表]
    UserMgmt -->|新增| UserAdd[新增用户]
    UserMgmt -->|编辑| UserEdit[编辑用户]
    UserMgmt -->|删除| UserDelete[删除用户]
    
    A5 -->|CRUD| RouteMgmt[路线管理]
    RouteMgmt -->|热门路线| HotRoute[热门路线推荐]
    RouteMgmt -->|个性化路线| PersonalRoute[个性化路线]
    
    A6 -->|管理| CommentMgmt[评论管理]
    CommentMgmt -->|查看| CommentList[评论列表]
    CommentMgmt -->|审核| CommentAudit[审核评论]
    CommentMgmt -->|删除| CommentDel[删除评论]
    
    A7 -->|统计| Statistics[统计分析]
    Statistics -->|景点热度| ScenicStat[景点点击统计]
    Statistics -->|评论统计| CommentStat[评论数量统计]
    
    A8 -->|设置| Settings[系统设置]
```

## 4. 游客功能模块流程

```mermaid
flowchart TB
    subgraph VisitorFunc["游客功能模块"]
        direction TB
        V1[首页/景点浏览]
        V2[景点搜索]
        V3[景点详情]
        V4[路线推荐]
        V5[评论查看]
        V6[发表评论]
    end
    
    V1 -->|访问| VisitorHome[visitor/index.jsp<br/>展示热门景点]
    VisitorHome -->|加载| LoadScenic[AJAX调用<br/>/visitor/loadScenicList]
    LoadScenic --> ScenicService[ScenicInfoService<br/>获取景点列表]
    ScenicService --> DB[(MySQL)]
    DB -->|返回| Display[页面展示景点卡片]
    
    V2 -->|搜索| Search[关键词搜索/分类筛选]
    Search -->|AJAX| ScenicAPI[/scenic/getScenicList]
    ScenicAPI -->|过滤| Filter[按类型/关键词过滤]
    Filter -->|返回| SearchResult[显示搜索结果]
    
    V3 -->|点击| ScenicDetail[查看景点详情]
    ScenicDetail -->|增加点击量| AddClick[调用/visitor/addClickCount]
    AddClick --> UpdateClick[更新click_count]
    UpdateClick --> ShowDetail[显示景点详情<br/>名称 地址 门票<br/>开放时间 介绍]
    
    V4 -->|查看| RouteView[查看路线推荐]
    RouteView -->|AJAX| RouteAPI[/route/getHotRoutes]
    RouteAPI -->|返回| RouteList[显示热门路线]
    RouteView -->|查看全部| AllRoute[/route/getAllRoutes]
    
    V5 -->|查看| ViewComment[查看景点评论]
    ViewComment -->|AJAX| CommentAPI[/comment/list?scenicId=xxx]
    CommentAPI -->|返回| CommentList[显示评论列表]
    ViewComment -->|统计| CommentStats[/comment/stats?scenicId=xxx]
    
    V6 -->|发表| AddComment[发表评论]
    AddComment -->|AJAX| CommentAddAPI[/comment/add]
    CommentAddAPI -->|保存| SaveComment[保存到数据库]
    SaveComment -->|返回| CommentSuccess[显示发表成功]
```

## 5. 数据流向总览

```mermaid
flowchart LR
    subgraph 前端["前端层 (JSP + LayUI + jQuery)"]
        direction TB
        F1[登录页面]
        F2[管理员后台]
        F3[游客首页]
    end
    
    subgraph 后端["后端层 (Spring + SpringMVC + MyBatis)"]
        direction TB
        B1[Controller层]
        B2[Service层]
        B3[Mapper层]
    end
    
    subgraph 存储["存储层"]
        direction TB
        S1[MySQL数据库]
        S2[Session会话]
    end
    
    F1 -->|HTTP POST/GET| B1
    F2 -->|HTTP AJAX| B1
    F3 -->|HTTP AJAX| B1
    
    B1 -->|调用| B2
    B2 -->|调用| B3
    B3 -->|SQL查询/更新| S1
    
    B1 -->|Session存储| S2
    S2 -->|验证| B1
```

## 6. 核心API接口一览

| 模块 | 接口路径 | 方法 | 功能描述 |
|------|----------|------|----------|
| 登录 | `/login` | GET | 显示登录页 |
| 登录 | `/login` | POST | 处理登录请求 |
| 登录 | `/logout` | GET | 退出登录 |
| 管理员 | `/admin/index` | GET | 管理员首页 |
| 管理员 | `/admin/scenic/list` | GET | 景点列表 |
| 管理员 | `/admin/scenic/add` | POST | 新增景点 |
| 管理员 | `/admin/user/list` | GET | 用户列表 |
| 管理员 | `/admin/route/list` | GET | 路线列表 |
| 管理员 | `/admin/comment/list` | GET | 评论列表 |
| 管理员 | `/admin/statistics` | GET | 统计分析 |
| 游客 | `/visitor/index` | GET | 游客首页 |
| 游客 | `/visitor/loadScenicList` | GET | 加载景点列表 |
| 游客 | `/visitor/addClickCount` | POST | 增加点击量 |
| 景点 | `/scenic/getScenicList` | GET | 获取景点列表 |
| 路线 | `/route/getHotRoutes` | GET | 获取热门路线 |
| 路线 | `/route/getAllRoutes` | GET | 获取所有路线 |
| 评论 | `/comment/list` | GET | 获取评论列表 |
| 评论 | `/comment/add` | POST | 添加评论 |
| 评论 | `/comment/stats` | GET | 评论统计 |

---

*该流程图基于SSM架构的旅游景点管理系统绘制，展示了用户从登录到使用各功能的完整流程。*