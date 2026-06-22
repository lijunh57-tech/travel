<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>景点管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="scenic">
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
        <div class="page-head"><h1 class="page-title">景点管理</h1><div class="breadcrumb">首页 / 景点管理</div></div>

        <section class="card">
            <div class="card-body">
                <div class="toolbar">
                    <input class="input" id="scenicNameInput" placeholder="景点名称">
                    <select class="select" id="scenicTypeSelect">
                        <option value="">全部类型</option>
                    </select>
                    <button class="btn btn-primary" id="scenicSearchBtn">搜索</button>
                    <button class="btn btn-light" id="scenicResetBtn">重置</button>
                    <button class="btn btn-primary" id="scenicAddBtn">新增景点</button>
                </div>
            </div>
        </section>

        <section class="card">
            <div class="card-header"><h3 class="card-title">景点列表</h3></div>
            <div class="card-body table-wrap">
                <table class="table">
                    <thead>
                    <tr><th>ID</th><th>景点名称</th><th>类型</th><th>门票</th><th>点击量</th><th>状态</th><th>操作</th></tr>
                    </thead>
                    <tbody id="scenicTableBody"></tbody>
                </table>
            </div>
        </section>
    </main>
</div>

<div class="modal-mask" id="scenicFormModal" data-mode="add">
    <div class="modal-panel">
        <div class="modal-head">
            <h3 class="modal-title" id="scenicFormTitle">新增景点</h3>
            <button type="button" class="modal-close" id="scenicFormCloseBtn">x</button>
        </div>
        <div class="modal-body">
            <input type="hidden" id="formScenicId">
            <div class="form-grid">
                <div class="form-item">
                    <label for="formScenicName">景点名称 *</label>
                    <input class="input" id="formScenicName" maxlength="100" placeholder="请输入景点名称">
                </div>
                <div class="form-item">
                    <label for="formTypeId">景点类型 *</label>
                    <select class="select" id="formTypeId">
                        <option value="">请选择类型</option>
                    </select>
                </div>
                <div class="form-item">
                    <label for="formAddress">景点地址 *</label>
                    <input class="input" id="formAddress" maxlength="200" placeholder="请输入景点地址">
                </div>
                <div class="form-item">
                    <label for="formOpeningHours">开放时间 *</label>
                    <select class="select" id="formOpeningHours">
                        <option value="">请选择开放时间</option>
                        <option value="全天开放">全天开放</option>
                        <option value="06:30-18:30">06:30-18:30</option>
                        <option value="07:30-18:00">07:30-18:00</option>
                        <option value="08:00-17:00">08:00-17:00</option>
                        <option value="08:30-17:00">08:30-17:00</option>
                        <option value="08:30-17:30">08:30-17:30</option>
                        <option value="09:00-17:00">09:00-17:00</option>
                        <option value="10:00-22:00">10:00-22:00</option>
                        <option value="18:00-22:00">18:00-22:00</option>
                    </select>
                </div>
                <div class="form-item">
                    <label for="formTicketPrice">门票价格</label>
                    <input class="input" id="formTicketPrice" type="number" min="0" step="1" placeholder="按元输入，例如 35">
                </div>
                <div class="form-item">
                    <label for="formStatus">状态</label>
                    <select class="select" id="formStatus">
                        <option value="1">上架</option>
                        <option value="0">下架</option>
                    </select>
                </div>
                <div class="form-item form-item-full">
                    <label for="formScenicImg">景点图片名称</label>
                    <input class="input" id="formScenicImg" maxlength="120" placeholder="例如：fuzimiao.jpg">
                </div>
                <div class="form-item form-item-full">
                    <label for="formAudioUrl">音频讲解名称</label>
                    <input class="input" id="formAudioUrl" maxlength="120" placeholder="例如：fuzimiao.mp3">
                </div>
                <div class="form-item form-item-full">
                    <label for="formScenicDesc">景点介绍</label>
                    <textarea id="formScenicDesc" maxlength="5000" placeholder="请输入景点介绍"></textarea>
                </div>
            </div>
            <div class="form-error" id="scenicFormError"></div>
        </div>
        <div class="modal-foot">
            <button type="button" class="btn btn-light" id="scenicFormCancelBtn">取消</button>
            <button type="button" class="btn btn-primary" id="scenicFormSaveBtn">保存</button>
        </div>
    </div>
</div>

<script>window.ctxPath='${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin-panel.js"></script>
<script src="${pageContext.request.contextPath}/js/admin-crud.js"></script>
</body>
</html>


