<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>景点导游 - 旅游系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/visitor.css">
    <script src="${pageContext.request.contextPath}/lib/jquery-3.6.4.min.js"></script>
    <script src="${pageContext.request.contextPath}/lib/layui.js"></script>
    <!-- 高德地图JS API -->
    <script type="text/javascript">
        window.AMapKey = 'd1b8e4c0b3c0d3e8f2a1b3c4d5e6f7a8'; // 高德地图API Key
    </script>
    <script type="text/javascript" src="https://webapi.amap.com/maps?v=2.0&key=d1b8e4c0b3c0d3e8f2a1b3c4d5e6f7a8"></script>
    <script>
        // 设置全局上下文路径
        window.ctxPath = '${pageContext.request.contextPath}';
    </script>
    <script src="${pageContext.request.contextPath}/js/visitor.js"></script>
</head>
<body>
    <div class="app-header">
        <div class="container">
            <div class="header-content">
                <h1 class="app-title">🗺️ 景点导游系统</h1>
                <div class="user-info">
                    <span class="username">
                        欢迎：<strong><%= session.getAttribute("username") != null ? session.getAttribute("username") : "游客" %></strong>
                    </span>
                    <c:if test="${sessionScope.loginUser != null && sessionScope.loginUser.userRole == 1}">
                        <button class="layui-btn layui-btn-normal layui-btn-sm" onclick="goAdmin()">返回管理端</button>
                    </c:if>
                    <button class="layui-btn layui-btn-danger layui-btn-sm" onclick="logout()">退出登录</button>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- 搜索区域 -->
        <div class="search-section">
            <div class="search-grid">
                <div class="search-input-group">
                    <i class="layui-icon layui-icon-search search-icon"></i>
                    <input type="text" id="searchInput" class="search-input" placeholder="搜索景点名称或地址...">
                </div>
                <select id="typeFilter" class="filter-select">
                    <option value="all">全部类型</option>
                    <option value="nature">自然景观</option>
                    <option value="culture">人文古迹</option>
                    <option value="leisure">休闲娱乐</option>
                </select>
            </div>
        </div>

        <!-- 热门景点推荐 -->
        <div class="section-title">
            <i class="layui-icon layui-icon-star"></i>
            热门景点推荐
        </div>
        <div class="scenic-grid" id="scenicList">
            <!-- 景点卡片将通过JavaScript动态加载 -->
            <div class="empty-state">
                <div class="empty-icon">📍</div>
                <p class="empty-text">正在加载景点数据...</p>
            </div>
        </div>

        <!-- 热门路线推荐模块（新增） -->
        <div class="route-section">
            <div class="section-title">
                <i class="layui-icon layui-icon-star"></i>
                热门路线推荐
            </div>
            <div class="route-scroll-container">
                <div class="route-card-wrapper" id="routeList">
                    <!-- 路线卡片将通过JavaScript动态加载 -->
                    <div class="empty-state">
                        <div class="empty-icon">🛣️</div>
                        <p class="empty-text">正在加载路线数据...</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 导航地图弹窗 -->
    <div id="navigationModal" class="nav-modal" style="display:none;">
        <div class="nav-modal-content">l
            <div class="nav-modal-header">
                <h3>路线导航</h3>
                <button class="nav-close-btn" onclick="closeNavigation()">×</button>
            </div>
            <div class="nav-info" id="navInfo">
                <div class="nav-from"><span class="nav-label">起点：</span><span class="nav-value" id="navStart"></span></div>
                <div class="nav-to"><span class="nav-label">终点：</span><span class="nav-value" id="navEnd"></span></div>
            </div>
            <div id="navMapContainer" class="nav-map-container"></div>
            <div class="nav-result" id="navResult">
                <div class="nav-distance" id="navDistance"></div>
                <div class="nav-time" id="navTime"></div>
            </div>
            <div class="nav-actions">
                <button class="nav-btn nav-btn-primary" onclick="openInGaode()">在高德地图中打开</button>
                <button class="nav-btn nav-btn-secondary" onclick="closeNavigation()">关闭</button>
            </div>
        </div>
    </div>
</body>
</html>