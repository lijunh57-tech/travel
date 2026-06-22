<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>登录 - 旅游景点管理系统</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- 引入CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/layui-custom.css">
    <!-- Font Awesome 图标 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/font-awesome.min.css">
    <!-- 引入JavaScript -->
    <script src="${pageContext.request.contextPath}/js/login.js"></script>
</head>
<body>
    <!-- 背景图片：使用指定路径下的图片，并覆盖全屏 -->
    <div class="bg-animation" style="background-image: url('${pageContext.request.contextPath}/images/loginbg.jpg'); background-size: cover; background-position: center; background-repeat: no-repeat;">
        <!-- 移除了原有的动态圆圈，仅保留静态背景图 -->
    </div>

    <div class="login-wrapper">
        <div class="login-box">
            <div class="login-header">
                <h1><i class="fas fa-map-marked-alt"></i> 旅游景点管理系统</h1>
                <p>探索世界，从心出发</p>
            </div>

            <div class="login-body">
                <%-- 错误提示 --%>
                <c:if test="${not empty msg}">
                    <div class="error-message">
                        <i class="fas fa-exclamation-circle"></i> ${msg}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <%-- 用户名 --%>
                    <div class="form-group">
                        <input type="text"
                               name="username"
                               class="form-control"
                               placeholder="请输入用户名"
                               required
                               autofocus>
                    </div>

                    <%-- 密码 --%>
                    <div class="form-group">
                        <input type="password"
                               name="password"
                               class="form-control"
                               placeholder="请输入密码"
                               required>
                    </div>

                    <%-- 用户类型 --%>
                    <div class="user-type-selector">
                        <div class="user-type-btn ${param.type == '0' ? 'active' : ''}"
                             onclick="selectUserType(0)">
                            <i class="fas fa-user"></i>
                            <span>游客</span>
                        </div>
                        <div class="user-type-btn ${param.type == '1' ? 'active' : ''}"
                             onclick="selectUserType(1)">
                            <i class="fas fa-user-shield"></i>
                            <span>管理员</span>
                        </div>
                        <input type="hidden" name="type" id="userType" value="0">
                    </div>

                    <%-- 登录按钮 --%>
                    <button type="submit" class="login-btn">
                        <i class="fas fa-sign-in-alt"></i> 登录系统
                    </button>
                </form>

                <div class="login-footer">
                <p>还没有账号？<a href="${pageContext.request.contextPath}/register" style="color: #667eea; text-decoration: none;">立即注册</a></p>
                    <p>© 2026 旅游景点管理系统 </p>
                </div>
            </div>
        </div>
    </div>

</body>
</html>