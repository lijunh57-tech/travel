<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>系统设置</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="settings">
<div class="admin-layout">
    <aside class="admin-sidebar" id="adminSidebar">
        <div class="brand"><div class="brand-logo">T</div><div class="brand-name">旅游管理</div></div>
        <div class="menu-group">
            <div class="menu-title">功能管理</div>
            <a class="menu-item" data-module="index" href="${pageContext.request.contextPath}/admin/index"><i class="layui-icon layui-icon-home"></i>控制台</a>
            <a class="menu-item" data-module="scenic" href="${pageContext.request.contextPath}/admin/scenic"><i class="layui-icon layui-icon-list"></i>景点管理</a>
            <a class="menu-item" data-module="route" href="${pageContext.request.contextPath}/admin/route"><i class="layui-icon layui-icon-location"></i>路线管理</a>
            <a class="menu-item" data-module="user" href="${pageContext.request.contextPath}/admin/user"><i class="layui-icon layui-icon-user"></i>用户管理</a>
            <a class="menu-item" data-module="comment" href="${pageContext.request.contextPath}/admin/comment"><i class="layui-icon layui-icon-dialogue"></i>评论管理</a>
            <a class="menu-item" data-module="statistics" href="${pageContext.request.contextPath}/admin/statistics"><i class="layui-icon layui-icon-chart"></i>统计分析</a>
            <a class="menu-item" data-module="settings" href="${pageContext.request.contextPath}/admin/settings"><i class="layui-icon layui-icon-set"></i>系统设置</a>
            <a class="menu-item" data-module="help" href="${pageContext.request.contextPath}/admin/help"><i class="layui-icon layui-icon-help"></i>帮助中心</a>
        </div>
    </aside>

    <header class="admin-topbar">
        <div class="topbar-left"><div class="toggle-btn" id="menuToggle"><i class="layui-icon layui-icon-spread-left"></i></div><div class="topbar-title">后台管理系统</div></div>
        <div class="topbar-user"><span>${username}</span><div class="avatar">A</div><button class="btn btn-light" id="gotoVisitorBtn">游客界面</button><button class="btn btn-light" id="logoutBtn">退出</button></div>
    </header>

    <main class="admin-content">
        <div class="page-head"><h1 class="page-title">系统设置</h1><div class="breadcrumb">首页 / 系统设置</div></div>
        <div class="settings-grid">
            <section class="card"><div class="card-header"><h3 class="card-title">站点配置</h3></div><div class="card-body"><div class="form-row"><label>站点名称</label><input class="input" style="width:100%;" value="旅游管理后台"></div><div class="form-row"><label>管理员邮箱</label><input class="input" style="width:100%;" value="admin@travel.com"></div><div class="form-row"><button class="btn btn-primary">保存配置</button></div></div></section>
            <section class="card"><div class="card-header"><h3 class="card-title">安全策略</h3></div><div class="card-body"><div class="form-row"><label>登录失败锁定阈值</label><input class="input" style="width:100%;" value="5"></div><div class="form-row"><label>会话超时（分钟）</label><input class="input" style="width:100%;" value="30"></div><div class="form-row"><button class="btn btn-primary">更新策略</button></div></div></section>
        </div>
    </main>
</div>
<script>window.ctxPath='${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin-panel.js"></script>
</body>
</html>



