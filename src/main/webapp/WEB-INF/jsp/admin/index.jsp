<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>控制台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="index">
<div class="admin-layout">
    <aside class="admin-sidebar" id="adminSidebar">
        <div class="brand">
            <div class="brand-logo">T</div>
            <div class="brand-name">旅游管理</div>
        </div>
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
        <div class="topbar-left">
            <div class="toggle-btn" id="menuToggle"><i class="layui-icon layui-icon-spread-left"></i></div>
            <div class="topbar-title">后台管理系统</div>
        </div>
        <div class="topbar-user">
            <span>${username}</span>
            <div class="avatar">A</div>
            <button class="btn btn-light" id="logoutBtn">退出</button>
        </div>
    </header>

    <main class="admin-content">
        <div class="page-head">
            <h1 class="page-title">控制台</h1>
            <div class="breadcrumb">首页 / 控制台</div>
        </div>

        <div class="stat-grid">
            <div class="stat-item"><h4>景点总数</h4><div class="num" id="scenicCount">-</div></div>
            <div class="stat-item"><h4>用户总数</h4><div class="num" id="userCount">-</div></div>
            <div class="stat-item"><h4>总点击量</h4><div class="num" id="clickCount">-</div></div>
            <div class="stat-item"><h4>今日访问</h4><div class="num" id="todayVisit">-</div></div>
        </div>

        <section class="card">
            <div class="card-header"><h3 class="card-title">最近访问记录</h3><button class="btn btn-light">导出</button></div>
            <div class="card-body table-wrap">
                <table class="table">
                    <thead><tr><th>ID</th><th>用户</th><th>访问时间</th><th>页面</th><th>状态</th></tr></thead>
                    <tbody>
                    <tr><td>1001</td><td>admin</td><td>2026-03-04 09:21</td><td>/admin/scenic</td><td>成功</td></tr>
                    <tr><td>1002</td><td>manager01</td><td>2026-03-04 09:18</td><td>/admin/user</td><td>成功</td></tr>
                    <tr><td>1003</td><td>ops</td><td>2026-03-04 09:12</td><td>/admin/settings</td><td>成功</td></tr>
                    </tbody>
                </table>
            </div>
        </section>
    </main>
</div>
<script>
    window.ctxPath = '${pageContext.request.contextPath}';
    fetch(window.ctxPath + '/admin/stats').then(function (r) { return r.json(); }).then(function (res) {
        if (res && (res.code === 0 || res.code === 200) && res.data) {
            document.getElementById('scenicCount').innerText = res.data.scenicCount;
            document.getElementById('userCount').innerText = res.data.userCount;
            document.getElementById('clickCount').innerText = res.data.totalClick;
            document.getElementById('todayVisit').innerText = res.data.todayVisit != null ? res.data.todayVisit : '0';
        }
    }).catch(function () {});
</script>
<script src="${pageContext.request.contextPath}/js/admin-panel.js"></script>
</body>
</html>


