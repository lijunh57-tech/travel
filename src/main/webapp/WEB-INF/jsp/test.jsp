<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>视图解析器测试</title>
</head>
<body>
    <h1>${message}</h1>
    <p>当前时间: <%= new java.util.Date() %></p>
    <p>如果看到这个页面，说明视图解析器配置正确！</p>

    <h2>测试链接：</h2>
    <ul>
        <li><a href="${pageContext.request.contextPath}/">根路径</a></li>
        <li><a href="${pageContext.request.contextPath}/loginPage">登录页</a></li>
        <li><a href="${pageContext.request.contextPath}/loginIn">登录接口</a></li>
        <li><a href="${pageContext.request.contextPath}/visitor/index">游客首页</a></li>
    </ul>
</body>
</html>