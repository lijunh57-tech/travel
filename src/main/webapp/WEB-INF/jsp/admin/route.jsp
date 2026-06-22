<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>路线推荐管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="route">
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
        <div class="page-head"><h1 class="page-title">路线推荐管理</h1><div class="breadcrumb">首页 / 路线推荐管理</div></div>

        <section class="card">
            <div class="card-body">
                <div class="toolbar">
                    <input class="input" id="routeNameInput" placeholder="路线名称">
                    <select class="select" id="routeTypeSelect">
                        <option value="">全部类型</option>
                        <option value="0">通用推荐</option>
                        <option value="1">个性推荐</option>
                    </select>
                    <select class="select" id="routeStatusSelect">
                        <option value="">全部状态</option>
                        <option value="1">启用</option>
                        <option value="0">停用</option>
                    </select>
                    <button class="btn btn-primary" id="routeSearchBtn">搜索</button>
                    <button class="btn btn-light" id="routeResetBtn">重置</button>
                    <button class="btn btn-primary" id="routeAddBtn">新增路线</button>
                    <button class="btn btn-light" id="routeExportBtn">导出终点</button>
                </div>
            </div>
        </section>

        <section class="card">
            <div class="card-header"><h3 class="card-title">路线列表</h3></div>
            <div class="card-body table-wrap">
                <table class="table">
                    <thead>
                    <tr><th>ID</th><th>路线名称</th><th>起点</th><th>终点</th><th>时长(分钟)</th><th>类型</th><th>状态</th><th>操作</th></tr>
                    </thead>
                    <tbody id="routeTableBody"></tbody>
                </table>
            </div>
        </section>
    </main>
</div>

<div class="modal-mask" id="routeFormModal" data-mode="add">
    <div class="modal-panel">
        <div class="modal-head">
            <h3 class="modal-title" id="routeFormTitle">新增路线</h3>
            <button type="button" class="modal-close" id="routeFormCloseBtn">x</button>
        </div>
        <div class="modal-body">
            <input type="hidden" id="routeId">
            <div class="form-grid">
                <div class="form-item">
                    <label for="routeName">路线名称 *</label>
                    <input class="input" id="routeName" maxlength="100" placeholder="例如：南京一日精华游">
                </div>
                <div class="form-item">
                    <label for="routeDuration">路线时长(分钟) *</label>
                    <input class="input" id="routeDuration" type="number" min="1" step="10" placeholder="例如：480">
                </div>
                <div class="form-item">
                    <label for="routeType">路线类型 *</label>
                    <select class="select" id="routeType">
                        <option value="0">通用推荐</option>
                        <option value="1">个性推荐</option>
                    </select>
                </div>
                <div class="form-item">
                    <label for="routeStatus">状态 *</label>
                    <select class="select" id="routeStatus">
                        <option value="1">启用</option>
                        <option value="0">停用</option>
                    </select>
                </div>
                <div class="form-item form-item-full">
                    <label for="routeStartPoint">起点 *</label>
                    <input class="input" id="routeStartPoint" maxlength="200" placeholder="例如：南京站">
                </div>
                <div class="form-item form-item-full">
                    <label for="routeEndPoint">终点（地图可识别文本）*</label>
                    <input class="input" id="routeEndPoint" maxlength="200" placeholder="例如：明孝陵景区 或 南京市玄武区中山陵陵园路3号 音乐台">
                </div>
                <div class="form-item form-item-full">
                    <label for="routeFuzzyKeyword">终点模糊匹配关键字</label>
                    <input class="input" id="routeFuzzyKeyword" placeholder="输入关键字后点击“打开高德检索”，在地图确认可达点后再回填终点">
                </div>
                <div class="form-item form-item-full">
                    <button type="button" class="btn btn-light" id="routeSearchMapBtn">打开高德检索</button>
                    <button type="button" class="btn btn-light" id="routePreviewNavBtn">预览导航(南航明故宫校区 -> 终点)</button>
                </div>
                <div class="form-item form-item-full">
                    <label for="routeDesc">路线描述</label>
                    <textarea id="routeDesc" maxlength="5000" placeholder="请输入路线推荐描述"></textarea>
                </div>
            </div>
            <div class="form-error" id="routeFormError"></div>
        </div>
        <div class="modal-foot">
            <button type="button" class="btn btn-light" id="routeFormCancelBtn">取消</button>
            <button type="button" class="btn btn-primary" id="routeFormSaveBtn">保存</button>
        </div>
    </div>
</div>

<script>window.ctxPath='${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin-panel.js"></script>
<script src="${pageContext.request.contextPath}/js/admin-crud.js"></script>
</body>
</html>
