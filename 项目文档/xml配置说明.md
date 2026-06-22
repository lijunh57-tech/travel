# Spring + SpringMVC + MyBatis 配置文件完整解析

## 一、web.xml（Web应用部署描述符）

| 配置项 | 类型 | 名称/类名 | 参数配置 | 作用说明 |
|--------|------|-----------|----------|----------|
| **全局参数** | context-param | contextConfigLocation | classpath:spring.xml | 指定Spring核心配置文件位置 |
| **监听器** | listener | ContextLoaderListener | org.springframework.web.context.ContextLoaderListener | Spring容器初始化监听器 |
| **前端控制器** | servlet | dispatcherServlet | servlet-class: org.springframework.web.servlet.DispatcherServlet | SpringMVC核心控制器 |
|  |  |  | init-param: contextConfigLocation → classpath:springmvc.xml | 指定SpringMVC配置文件 |
|  |  |  | load-on-startup: 1 | 应用启动时立即加载 |
| **Servlet映射** | servlet-mapping | dispatcherServlet | url-pattern: / | 拦截所有请求（除静态资源） |
| **字符编码过滤器** | filter | characterEncodingFilter | filter-class: org.springframework.web.filter.CharacterEncodingFilter | 解决中文乱码问题 |
|  |  |  | init-param: encoding → UTF-8 | 强制请求编码为UTF-8 |
|  |  |  | init-param: forceEncoding → true | 强制响应编码为UTF-8 |
| **过滤器映射** | filter-mapping | characterEncodingFilter | url-pattern: /* | 过滤所有请求 |
| **HTTP方法过滤器** | filter | hiddenHttpMethodFilter | filter-class: org.springframework.web.filter.HiddenHttpMethodFilter | 支持RESTful风格PUT/DELETE方法 |
| **过滤器映射** | filter-mapping | hiddenHttpMethodFilter | url-pattern: /* | 过滤所有请求 |
| **Session配置** | session-config | session-timeout | 30 | Session超时时间（分钟） |
| **欢迎文件列表** | welcome-file-list | index.jsp |  | 默认首页文件 |

## 二、spring.xml（Spring核心配置）

| 配置项 | 命名空间/元素 | 属性/子元素 | 值/配置 | 作用说明 |
|--------|-------------|------------|--------|----------|
| **组件扫描** | context:component-scan | base-package | com.travel.service | 扫描Service层注解（@Service） |
| **属性文件加载** | context:property-placeholder | location | classpath:db.properties | 加载数据库配置文件 |
| **Druid数据源** | bean | id | dataSource | 数据源Bean ID |
|  |  | class | com.alibaba.druid.pool.DruidDataSource | Druid连接池类 |
| **数据源属性** | property | name=driverClassName | ${jdbc.driver} | 数据库驱动类名 |
|  | property | name=url | ${jdbc.url} | 数据库连接URL |
|  | property | name=username | ${jdbc.username} | 数据库用户名 |
|  | property | name=password | ${jdbc.password} | 数据库密码 |
|  | property | name=initialSize | 5 | 连接池初始连接数 |
|  | property | name=minIdle | 5 | 连接池最小空闲连接数 |
|  | property | name=maxActive | 20 | 连接池最大活跃连接数 |
| **SqlSessionFactory** | bean | id | sqlSessionFactory | MyBatis会话工厂Bean ID |
|  |  | class | org.mybatis.spring.SqlSessionFactoryBean | MyBatis-Spring整合工厂类 |
| **工厂属性** | property | name=dataSource | ref="dataSource" | 引用数据源Bean |
|  | property | name=mapperLocations | classpath:mapper/*.xml | 扫描Mapper XML映射文件 |
|  | property | name=typeAliasesPackage | com.travel.entity | 实体类包别名设置 |
| **Mapper接口扫描** | mybatis:scan | base-package | com.travel.mapper | 扫描Mapper接口生成代理对象 |
| **事务管理器** | bean | id | transactionManager | 事务管理器Bean ID |
|  |  | class | org.springframework.jdbc.datasource.DataSourceTransactionManager | 数据源事务管理器 |
| **事务管理器属性** | property | name=dataSource | ref="dataSource" | 引用数据源Bean |
| **事务注解驱动** | tx:annotation-driven | transaction-manager | transactionManager | 启用@Transactional注解事务管理 |

## 三、springmvc.xml（Spring MVC配置）

| 配置项 | 命名空间/元素 | 属性/子元素 | 值/配置 | 作用说明 |
|--------|-------------|------------|--------|----------|
| **组件扫描** | context:component-scan | base-package | com.travel.controller | 扫描Controller层注解（@Controller） |
| **注解驱动** | mvc:annotation-driven |  |  | 启用Spring MVC注解支持 |
| **消息转换器** | mvc:message-converters |  |  | 配置HTTP消息转换器列表 |
| **JSON转换器** | bean | class | org.springframework.http.converter.json.MappingJackson2HttpMessageConverter | Jackson JSON消息转换器 |
| **ObjectMapper** | property | name=objectMapper | <bean class="com.fasterxml.jackson.databind.ObjectMapper"/> | Jackson对象映射器 |
| **视图解析器** | bean | class | org.springframework.web.servlet.view.InternalResourceViewResolver | JSP内部资源视图解析器 |
| **视图解析器属性** | property | name=prefix | /WEB-INF/jsp/ | JSP文件前缀路径 |
|  | property | name=suffix | .jsp | JSP文件后缀 |
|  | property | name=exposeContextBeansAsAttributes | true | 将Spring Bean暴露为JSP属性 |
| **静态资源处理** | mvc:default-servlet-handler |  |  | 放行静态资源请求 |
| **视图控制器** | mvc:view-controller | path | / | 根路径映射 |
|  |  | view-name | login | 映射到login视图 |

## 四、pom.xml（Maven项目配置）

| 配置项 | 元素 | 子元素/属性 | 值/配置 | 作用说明 |
|--------|------|------------|--------|----------|
| **项目坐标** | groupId |  | com.travel | 组织标识 |
|  | artifactId |  | travel-system | 项目标识 |
|  | version |  | 1.0-SNAPSHOT | 版本号 |
|  | packaging |  | war | 打包类型 |
| **属性配置** | properties | spring.version | 5.3.30 | Spring框架版本 |
|  |  | mybatis.version | 3.5.9 | MyBatis框架版本 |
|  |  | mybatis-spring.version | 2.0.7 | MyBatis-Spring整合版本 |
|  |  | maven.compiler.source | 17 | 源代码JDK版本 |
|  |  | maven.compiler.target | 17 | 目标字节码JDK版本 |
|  |  | project.build.sourceEncoding | UTF-8 | 项目编码 |
| **Spring核心依赖** | dependency | groupId | org.springframework | Spring组织 |
|  |  | artifactId | spring-context | Spring上下文核心 |
|  |  | version | ${spring.version} | 版本跟随属性 |
| **Spring JDBC** | dependency | artifactId | spring-jdbc | Spring JDBC支持 |
| **Spring事务** | dependency | artifactId | spring-tx | Spring事务管理 |
| **Spring Web** | dependency | artifactId | spring-web | Spring Web支持 |
| **Spring MVC** | dependency | artifactId | spring-webmvc | Spring MVC框架 |
| **MyBatis核心** | dependency | groupId | org.mybatis | MyBatis组织 |
|  |  | artifactId | mybatis | MyBatis ORM框架 |
| **MyBatis-Spring整合** | dependency | artifactId | mybatis-spring | MyBatis与Spring整合 |
| **Druid连接池** | dependency | groupId | com.alibaba | 阿里巴巴组织 |
|  |  | artifactId | druid | Druid数据库连接池 |
|  |  | version | 1.2.8 | 连接池版本 |
| **MySQL驱动** | dependency | groupId | mysql | MySQL组织 |
|  |  | artifactId | mysql-connector-java | MySQL JDBC驱动 |
|  |  | version | 8.0.28 | 驱动版本 |
| **JSON处理** | dependency | groupId | com.fasterxml.jackson.core | Jackson组织 |
|  |  | artifactId | jackson-databind | Jackson数据绑定库 |
|  |  | version | 2.13.2 | Jackson版本 |
| **Servlet API** | dependency | groupId | javax.servlet | Java Servlet组织 |
|  |  | artifactId | javax.servlet-api | Servlet API |
|  |  | version | 4.0.1 | Servlet版本 |
|  |  | scope | provided | 容器提供 |
| **JSP API** | dependency | artifactId | jsp-api | JSP API |
|  |  | version | 2.2 | JSP版本 |
|  |  | scope | provided | 容器提供 |
| **JSTL标签库** | dependency | artifactId | jstl | JSTL标签库 |
|  |  | version | 1.2 | JSTL版本 |
| **JUnit测试** | dependency | groupId | junit | JUnit组织 |
|  |  | artifactId | junit | JUnit测试框架 |
|  |  | version | 4.12 | JUnit版本 |
|  |  | scope | test | 测试范围 |
| **编译插件** | plugin | groupId | org.apache.maven.plugins | Maven插件组织 |
|  |  | artifactId | maven-compiler-plugin | Maven编译插件 |
|  |  | version | 3.11.0 | 插件版本 |
| **编译配置** | configuration | source | ${maven.compiler.source} | 源代码版本JDK17 |
|  |  | target | ${maven.compiler.target} | 目标字节码版本JDK17 |
|  |  | encoding | ${project.build.sourceEncoding} | 编译编码UTF-8 |
| **Tomcat插件** | plugin | groupId | org.apache.tomcat.maven | Tomcat Maven插件组织 |
|  |  | artifactId | tomcat7-maven-plugin | Tomcat7插件 |
|  |  | version | 2.2 | 插件版本 |
| **Tomcat配置** | configuration | port | 8080 | Tomcat服务端口 |
|  |  | path | /travel | 应用上下文路径 |
|  |  | uriEncoding | UTF-8 | URI编码格式 |

## 五、配置文件关系与层次结构

| 配置文件 | 作用层次 | 加载顺序 | 依赖关系 |
|----------|----------|----------|----------|
| **web.xml** | Web容器层 | 1 | 容器启动时首先加载 |
| **spring.xml** | 业务层+数据层 | 2 | 通过ContextLoaderListener加载 |
| **springmvc.xml** | 控制层+视图层 | 3 | 通过DispatcherServlet加载 |
| **pom.xml** | 项目依赖管理 | 0 | 构建前确定依赖版本 |

### 容器层次关系图：
```
Web容器 (Tomcat)
├── ServletContext
│   ├── Root WebApplicationContext (spring.xml)
│   │   ├── Service Bean (@Service)
│   │   ├── Mapper Bean (@Mapper)
│   │   ├── DataSource Bean
│   │   └── Transaction Manager Bean
│   └── Servlet WebApplicationContext (springmvc.xml)
│       ├── Controller Bean (@Controller)
│       ├── View Resolver Bean
│       └── Handler Mappings
└── Filters & Listeners
    ├── CharacterEncodingFilter
    └── HiddenHttpMethodFilter
```

### 请求处理流程：
1. 客户端请求到达Web容器
2. CharacterEncodingFilter处理编码（UTF-8）
3. HiddenHttpMethodFilter处理HTTP方法转换
4. DispatcherServlet接收请求
5. HandlerMapping寻找匹配的Controller方法
6. Controller调用Service层业务逻辑
7. Service层通过Mapper访问数据库
8. 返回视图名称或JSON数据
9. ViewResolver解析JSP视图
10. 响应返回客户端

## 六、关键配置注意事项

| 配置项 | 关键点 | 常见问题 | 解决方案 |
|--------|--------|----------|----------|
| **Spring上下文分离** | 两个ApplicationContext | Bean无法注入 | Controller扫描在springmvc.xml，Service扫描在spring.xml |
| **事务管理** | @Transactional生效 | 事务不生效 | 确保在Service层使用，且类需被Spring管理 |
| **静态资源** | mvc:default-servlet-handler | 静态资源404 | 确保静态资源放在webapp目录，而非WEB-INF |
| **JSON转换** | MappingJackson2HttpMessageConverter | JSON返回406错误 | 正确配置ObjectMapper，添加jackson-databind依赖 |
| **JDK17兼容** | Tomcat7反射权限 | 启动报错IllegalAccess | 添加HiddenHttpMethodFilter作为兜底解决方案 |
| **字符编码** | forceEncoding=true | 中文乱码 | 确保请求和响应都强制使用UTF-8编码 |

这个完整的配置解析表涵盖了SSM框架整合的所有关键配置点，便于开发者在项目维护和问题排查时快速定位配置项。