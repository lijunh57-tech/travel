# 旅游景点管理系统 - README

## 项目概述
本项目是基于 **Spring + SpringMVC + MyBatis (SSM)** 架构开发的旅游景点管理系统，实现了管理员/游客的登录认证、权限分流（管理员后台/游客首页）、景点信息管理、景点浏览等核心功能，采用MVC分层设计，结构清晰、易扩展。

## 技术栈
| 分层         | 核心技术                          |
|--------------|-----------------------------------|
| 后端         | Spring + SpringMVC + MyBatis      |
| 数据库       | MySQL 8.0+                        |
| 连接池       | Druid                             |
| 前端         | LayUI + JSP + jQuery              |
| 构建工具     | Maven                             |
| 服务器       | Tomcat 7（通过maven-tomcat7插件启动） |

## MVC架构设计 & 核心类/接口功能
### 1. 模型层（Model）- 数据模型/持久层
#### 1.1 实体类（Entity）
| 类名          | 包路径                  | 功能描述                     |
|---------------|-------------------------|------------------------------|
| `SysUser`     | `com.travel.entity`     | 系统用户实体，映射`sys_user`表，包含用户ID、用户名、密码、用户角色（0-游客/1-管理员）等核心字段 |
| `ScenicInfo`  | `com.travel.entity`     | 景点信息实体，映射`scenic_info`表，包含景点ID、名称、地址、门票价格、点击量、状态等字段 |

#### 1.2 持久层（Mapper/DAO）
| 接口/类名               | 包路径                      | 功能描述                     |
|------------------------|-----------------------------|------------------------------|
| `SysUserMapper`        | `com.travel.mapper`         | MyBatis映射接口，定义用户查询相关SQL操作（如根据用户名+密码查询用户） |
| `SysUserMapper.xml`    | `resources/mapper`          | MyBatis XML映射文件，编写`sys_user`表的SQL语句（如`queryUserInfoByNameAndPassword`） |
| `ScenicInfoMapper`     | `com.travel.mapper`         | MyBatis映射接口，定义景点信息相关SQL操作（如查询所有正常状态的景点、增加景点点击量） |
| `ScenicInfoMapper.xml` | `resources/mapper`          | MyBatis XML映射文件，编写`scenic_info`表的SQL语句（如`queryAllNormalScenic`、`incrementClickCount`） |

#### 1.3 服务层（Service）
| 接口/类名               | 包路径                      | 功能描述                     |
|------------------------|-----------------------------|------------------------------|
| `SysUserService`       | `com.travel.service`        | 业务接口，定义用户相关业务逻辑规范（如用户登录校验） |
| `SysUserServiceImpl`   | `com.travel.service.impl`   | 业务实现类，实现`SysUserService`接口，封装密码MD5加密、调用Mapper查询数据库等核心业务逻辑 |
| `ScenicInfoService`    | `com.travel.service`        | 业务接口，定义景点信息相关业务逻辑规范（如获取所有正常景点、更新点击量） |
| `ScenicInfoServiceImpl`| `com.travel.service.impl`   | 业务实现类，实现`ScenicInfoService`接口，通过调用`ScenicInfoMapper`实现对景点信息的业务处理 |

### 2. 控制层（Controller）- 请求处理/路由
| 类名               | 包路径                  | 功能描述                     |
|--------------------|-------------------------|------------------------------|
| `LoginController`  | `com.travel.controller` | 登录核心控制器：<br>1. 根路径`/`跳转登录页；<br>2. `POST /loginIn`处理登录请求（校验用户名/密码/用户类型，跳过验证码）；<br>3. `GET /logout`退出登录（清空Session） |
| `AdminController`  | `com.travel.controller` | 管理员模块控制器：<br>1. `GET /admin/index`映射管理员首页，实现登录后管理员权限分流 |
| `VisitorController` | `com.travel.controller` | 游客模块控制器：<br>1. `GET /visitor/index`映射游客首页（需登录验证）；<br>2. `POST /visitor/loadScenicList`加载景点列表（AJAX接口）；<br>3. `POST /visitor/addClickCount`新增景点点击量（AJAX接口）；<br>4. `GET /visitor/logout`退出登录（清空Session并重定向到登录页） |

### 3. 视图层（View）- 页面展示
| 页面路径                          | 功能描述                     |
|-----------------------------------|------------------------------|
| `/WEB-INF/jsp/login.jsp`          | 登录页：用户名/密码/用户类型输入，表单提交到`/loginIn`，已注释验证码模块 |
| `/WEB-INF/jsp/admin/index.jsp`    | 管理员首页：展示管理员欢迎信息、功能导航（景点管理/用户管理）、退出登录按钮 |
| `/WEB-INF/jsp/visitor/index.jsp`  | 游客首页：展示游客欢迎信息、热门景点推荐（通过AJAX动态加载景点数据）、景点卡片展示（名称、地址、门票、点击量等）、景点详情查看、点击量增加、退出登录功能 |

### 4. 核心配置文件
| 配置文件路径                | 功能描述                     |
|-----------------------------|------------------------------|
| `resources/spring.xml`      | Spring核心配置：数据源（Druid）、MyBatis整合、包扫描、事务管理等 |
| `resources/db.properties`   | 数据库连接配置：MySQL URL（指向`travel`库）、用户名、密码、驱动类 |
| `resources/springmvc.xml`   | SpringMVC配置：Controller层扫描、注解驱动、视图解析器、静态资源处理、JSON消息转换器等 |
| `web.xml`                   | Web配置：SpringMVC前端控制器（DispatcherServlet）、字符编码过滤器、Session配置、欢迎页面等 |

## 快速启动
### 1. 环境准备
- JDK 17（或JDK 8）
- MySQL 8.0+
- Maven 3.6+
- IDEA/Eclipse（推荐IDEA）

### 2. 数据库初始化
```sql
-- 1. 创建数据库
CREATE DATABASE IF NOT EXISTS travel DEFAULT CHARSET utf8mb4;
USE travel;

-- 2. 创建用户表（已有）
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `user_id` INT NOT NULL AUTO_INCREMENT COMMENT '用户ID（主键）',
  `username` VARCHAR(50) NOT NULL COMMENT '登录用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '登录密码（MD5加密）',
  `user_role` TINYINT NOT NULL COMMENT '用户角色：1=管理员，0=游客',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 3. 创建景点信息表（新增）
DROP TABLE IF EXISTS `scenic_info`;
CREATE TABLE `scenic_info` (
  `scenic_id` INT NOT NULL AUTO_INCREMENT COMMENT '景点ID（主键）',
  `scenic_name` VARCHAR(100) NOT NULL COMMENT '景点名称',
  `type_id` INT NOT NULL COMMENT '关联景点类型表（外键）',
  `address` VARCHAR(200) NOT NULL COMMENT '景点地址',
  `opening_hours` VARCHAR(100) NOT NULL COMMENT '开放时间（如：08:00-18:00）',
  `ticket_price` DECIMAL(10,2) DEFAULT 0.00 COMMENT '门票价格（元，保留2位小数）',
  `scenic_desc` TEXT COMMENT '景点详细介绍',
  `click_count` INT NOT NULL DEFAULT 0 COMMENT '点击量（统计热门程度）',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-下架',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`scenic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='景点信息表';

-- 4. 创建景点类型表（新增）
DROP TABLE IF EXISTS `scenic_type`;
CREATE TABLE `scenic_type` (
  `type_id` INT NOT NULL AUTO_INCREMENT COMMENT '类型ID（主键）',
  `type_name` VARCHAR(50) NOT NULL COMMENT '类型名称（如：自然景观）',
  `type_desc` VARCHAR(200) DEFAULT '' COMMENT '类型描述',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_type_name` (`type_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='景点类型表';

-- 5. 插入测试数据（密码123的MD5：202cb962ac59075b964b07152d234b70）
INSERT INTO `sys_user` (`username`, `password`, `user_role`) 
VALUES ('admin', '202cb962ac59075b964b07152d234b70', 1),
       ('test', '202cb962ac59075b964b07152d234b70', 0);

-- 6. 插入景点类型测试数据
INSERT INTO `scenic_type` (`type_name`, `type_desc`) VALUES 
('自然景观', '自然风光类景点'),
('人文古迹', '历史文化遗址类景点');

-- 7. 插入景点信息测试数据
INSERT INTO `scenic_info` (`scenic_name`, `type_id`, `address`, `opening_hours`, `ticket_price`, `scenic_desc`, `click_count`, `status`) 
VALUES 
('故宫博物院', 2, '北京市东城区景山前街4号', '08:30-17:00', 60.00, '中国古代宫殿建筑之精华', 120, 1),
('长城', 2, '北京市延庆区八达岭镇', '06:30-19:00', 40.00, '世界文化遗产，中国古代军事防御工程', 180, 1),
('西湖', 1, '浙江省杭州市西湖区龙井路1号', '全天开放', 0.00, '中国著名风景名胜区', 95, 1);
```

### 3. 项目配置
1. 修改`resources/db.properties`，适配本地MySQL配置：
   ```properties
   jdbc.driver=com.mysql.cj.jdbc.Driver
   jdbc.url=jdbc:mysql://localhost:3306/travel?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=UTC
   jdbc.username=root  # 替换为本地MySQL用户名
   jdbc.password=root  # 替换为本地MySQL密码
   ```

### 4. 启动项目
- IDEA中执行Maven命令：`mvn clean tomcat7:run`
- 访问地址：`http://localhost:8080/travel`

## 核心功能使用
### 1. 登录功能
| 角色     | 用户名 | 密码 | 登录后跳转地址                     |
|----------|--------|------|------------------------------------|
| 管理员   | admin  | 123  | `http://localhost:8080/travel/admin/index` |
| 游客     | test   | 123  | `http://localhost:8080/travel/visitor/index` |

### 2. 游客功能
| 功能         | 访问方式                 | 实现描述                                                                 |
|--------------|--------------------------|--------------------------------------------------------------------------|
| 景点列表浏览 | 游客首页自动加载         | 通过AJAX调用`/visitor/loadScenicList`，由`VisitorController`调用`ScenicInfoService`，再通过`ScenicInfoMapper`查询数据库 |
| 景点点击量   | 点击景点卡片"点击"按钮   | 通过AJAX调用`/visitor/addClickCount`，由`VisitorController`调用`ScenicInfoService`的`addClickCount`方法，通过`ScenicInfoMapper`更新数据库 |
| 退出登录     | 点击"退出登录"按钮       | 跳转到`/visitor/logout`，由`VisitorController`清空Session并重定向到登录页 |

### 3. 退出登录
- 管理员/游客首页点击「退出登录」按钮，清空Session并跳转回登录页。

## 项目结构（核心目录）
```
travel-system/
├── src/main/java/com/travel/
│   ├── controller/           # 控制层
│   │   ├── LoginController.java     # 登录控制器
│   │   ├── AdminController.java     # 管理员控制器
│   │   └── VisitorController.java   # 游客控制器（新增景点浏览功能）
│   ├── entity/               # 实体层
│   │   ├── SysUser.java             # 用户实体
│   │   └── ScenicInfo.java          # 景点信息实体（新增）
│   ├── mapper/               # Mapper接口层
│   │   ├── SysUserMapper.java       # 用户Mapper接口
│   │   └── ScenicInfoMapper.java    # 景点信息Mapper接口（新增）
│   └── service/              # 服务层
│       ├── SysUserService.java               # 用户服务接口
│       ├── ScenicInfoService.java            # 景点信息服务接口（新增）
│       └── impl/
│           ├── SysUserServiceImpl.java       # 用户服务实现类
│           └── ScenicInfoServiceImpl.java    # 景点信息服务实现类（新增）
├── src/main/resources/
│   ├── mapper/               # MyBatis XML映射文件
│   │   ├── SysUserMapper.xml         # 用户SQL映射
│   │   └── ScenicInfoMapper.xml      # 景点信息SQL映射（新增）
│   ├── db.properties         # 数据库配置
│   ├── spring.xml            # Spring核心配置
│   └── springmvc.xml         # SpringMVC配置
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── jsp/              # 视图层
│   │   │   ├── login.jsp                     # 登录页
│   │   │   ├── admin/
│   │   │   │   └── index.jsp                 # 管理员首页
│   │   │   └── visitor/
│   │   │       └── index.jsp                 # 游客首页（新增景点浏览功能）
│   │   └── web.xml           # Web配置
│   ├── css/                  # 前端样式
│   ├── images/               # 前端图片
│   └── lib/                  # 前端依赖（jQuery/LayUI）
└── pom.xml                   # Maven依赖配置
```

## 已实现模块详细说明
### 1. 游客景点浏览模块
#### 1.1 功能描述
- 游客登录后进入首页，自动加载景点列表
- 展示景点基本信息：名称、地址、门票价格、点击量等
- 支持点击景点卡片增加点击量
- 支持查看景点详情

#### 1.2 实现路径
```
前端请求 → VisitorController → ScenicInfoService → ScenicInfoMapper → 数据库
```

#### 1.3 核心类说明
| 类/接口名              | 包路径                      | 实现功能                                                                 |
|------------------------|-----------------------------|--------------------------------------------------------------------------|
| `VisitorController`    | `com.travel.controller`     | 处理游客相关请求：<br>1. `visitorIndex()`: 跳转游客首页<br>2. `loadScenicList()`: 加载景点列表（AJAX）<br>3. `addClickCount()`: 增加景点点击量（AJAX）<br>4. `logout()`: 退出登录 |
| `ScenicInfoService`    | `com.travel.service`        | 景点信息服务接口，定义：<br>1. `getAllNormalScenic()`: 获取所有正常状态的景点<br>2. `addClickCount()`: 增加景点点击量 |
| `ScenicInfoServiceImpl`| `com.travel.service.impl`   | 景点信息服务实现类，注入`ScenicInfoMapper`，实现接口方法                   |
| `ScenicInfoMapper`     | `com.travel.mapper`         | MyBatis映射接口，定义：<br>1. `queryAllNormalScenic()`: 查询所有正常状态景点<br>2. `incrementClickCount()`: 增加点击量 |
| `ScenicInfoMapper.xml` | `resources/mapper`          | SQL映射文件，编写实际SQL语句，包括多表关联查询（景点+类型）                |
| `ScenicInfo`           | `com.travel.entity`         | 景点实体类，映射`scenic_info`表字段                                        |

#### 1.4 数据流示例
1. **加载景点列表**：
   - 前端JSP页面通过AJAX发送POST请求到`/visitor/loadScenicList`
   - `VisitorController.loadScenicList()`接收请求
   - 调用`ScenicInfoService.getAllNormalScenic()`
   - 调用`ScenicInfoMapper.queryAllNormalScenic()`
   - 执行SQL：`SELECT * FROM scenic_info WHERE status = 1`
   - 返回JSON格式的景点列表数据，前端渲染展示

2. **增加点击量**：
   - 用户点击景点卡片上的"点击"按钮
   - 前端发送AJAX请求到`/visitor/addClickCount`，携带景点ID
   - `VisitorController.addClickCount()`接收请求
   - 调用`ScenicInfoService.addClickCount(scenicId)`
   - 调用`ScenicInfoMapper.incrementClickCount(scenicId)`
   - 执行SQL：`UPDATE scenic_info SET click_count = click_count + 1 WHERE scenic_id = ?`
   - 返回操作结果，前端刷新景点列表

## 待扩展功能
1. 验证码模块恢复（前端+后端`/verifyCode`接口）；
2. 景点管理模块（增删改查）；
3. 用户管理模块（管理员对游客账号的管理）；
4. 密码加密优化（如加盐MD5）；
5. 权限拦截（未登录用户禁止访问/admin/visitor路径）；
6. 景点详情页面优化（独立页面而非弹窗）；
7. 景点搜索、筛选、排序功能；
8. 景点评价系统。

## 常见问题解决
1. **程序包org.apache.ibatis.annotations不存在**：添加MyBatis核心依赖（`org.mybatis:mybatis:3.5.9`）；
2. **tomcat7:run命令找不到**：在pom.xml中配置`tomcat7-maven-plugin`插件；
3. **登录报"用户名或密码错误"**：数据库密码需存储MD5加密值（如123→202cb962ac59075b964b07152d234b70）；
4. **/admin/index或/visitor/index报404**：确保Controller映射和JSP视图路径匹配（`return "admin/index"`对应`/WEB-INF/jsp/admin/index.jsp`）；
5. **景点数据不显示**：检查数据库`scenic_info`表是否有`status=1`的数据，检查Mapper接口与XML映射文件方法名是否一致；
6. **前端静态资源404**：确保`webapp/lib`目录下存在jQuery和LayUI文件，或使用CDN链接。

## 项目特点
1. **分层清晰**：严格遵循MVC架构，层次分明，便于维护扩展；
2. **前后端分离**：前端通过AJAX与后端交互，提升用户体验；
3. **配置完整**：提供完整的SSM框架配置文件，便于学习参考；
4. **功能实用**：实现旅游景点管理系统的核心功能，具有实际应用价值。