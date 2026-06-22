<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>帮助中心</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="help">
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
        <div class="topbar-user"><span>${username}</span><div class="avatar">A</div><button class="btn btn-light" id="logoutBtn">退出</button></div>
    </header>

    <main class="admin-content">
        <div class="page-head"><h1 class="page-title">帮助中心</h1><div class="breadcrumb">首页 / 帮助中心</div></div>
        <section class="card"><div class="card-header"><h3 class="card-title">常见操作</h3></div><div class="card-body"><ul class="help-list"><li>景点管理：进入“景点管理”可新增、编辑、删除景点。</li><li>用户管理：在“用户管理”中可重置密码和禁用账号。</li><li>统计分析：在“统计分析”中查看访问量和热门景点。</li><li>系统设置：修改站点信息和安全策略后，点击保存生效。</li></ul></div></section>
        <section class="card"><div class="card-header"><h3 class="card-title">技术支持</h3></div><div class="card-body"><p>支持邮箱：admin@travel.com</p><p>工作时间：周一至周五 09:00-18:00</p><p>紧急联系电话：400-800-1234</p></div></section>
    </main>
</div>
<script>window.ctxPath='${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin-panel.js"></script>
</body>
</html>


