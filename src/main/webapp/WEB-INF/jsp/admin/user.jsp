<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="user">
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
        <div class="page-head"><h1 class="page-title">用户管理</h1><div class="breadcrumb">首页 / 用户管理</div></div>

        <section class="card">
            <div class="card-body">
                <div class="toolbar">
                    <input class="input" id="userNameInput" placeholder="用户名">
                    <select class="select" id="userRoleSelect">
                        <option value="">全部角色</option>
                        <option value="0">游客</option>
                        <option value="1">管理员</option>
                    </select>
                    <button class="btn btn-primary" id="userSearchBtn">搜索</button>
                    <button class="btn btn-light" id="userResetBtn">重置</button>
                    <button class="btn btn-primary" id="userAddBtn">添加用户</button>
                </div>
            </div>
        </section>

        <section class="card">
            <div class="card-header"><h3 class="card-title">用户列表</h3></div>
            <div class="card-body table-wrap">
                <table class="table">
                    <thead><tr><th>ID</th><th>用户名</th><th>姓名</th><th>手机号</th><th>角色</th><th>操作</th></tr></thead>
                    <tbody id="userTableBody"></tbody>
                </table>
            </div>
        </section>
    </main>
</div>

<div class="modal-mask" id="userFormModal" data-mode="add">
    <div class="modal-panel">
        <div class="modal-head">
            <h3 class="modal-title" id="userFormTitle">新增用户</h3>
            <button type="button" class="modal-close" id="userFormCloseBtn">x</button>
        </div>
        <div class="modal-body">
            <input type="hidden" id="formUserId">
            <div class="form-grid">
                <div class="form-item">
                    <label for="formUsername">用户名 *</label>
                    <input class="input" id="formUsername" maxlength="50" placeholder="请输入用户名">
                </div>
                <div class="form-item">
                    <label for="formUserRole">角色 *</label>
                    <select class="select" id="formUserRole">
                        <option value="0">游客</option>
                        <option value="1">管理员</option>
                    </select>
                </div>
                <div class="form-item">
                    <label for="formPassword">密码 <span id="passwordHint">*（新增必填）</span></label>
                    <input class="input" id="formPassword" maxlength="100" placeholder="请输入密码">
                </div>
                <div class="form-item">
                    <label for="formRealName">姓名</label>
                    <input class="input" id="formRealName" maxlength="50" placeholder="请输入姓名">
                </div>
                <div class="form-item form-item-full">
                    <label for="formPhone">手机号</label>
                    <input class="input" id="formPhone" maxlength="20" placeholder="请输入手机号">
                </div>
            </div>
            <div class="form-error" id="userFormError"></div>
        </div>
        <div class="modal-foot">
            <button type="button" class="btn btn-light" id="userFormCancelBtn">取消</button>
            <button type="button" class="btn btn-primary" id="userFormSaveBtn">保存</button>
        </div>
    </div>
</div>

<div class="modal-mask" id="userPwdModal">
    <div class="modal-panel modal-panel-sm">
        <div class="modal-head">
            <h3 class="modal-title">重置密码</h3>
            <button type="button" class="modal-close" id="userPwdCloseBtn">x</button>
        </div>
        <div class="modal-body">
            <input type="hidden" id="pwdUserId">
            <div class="form-grid" style="grid-template-columns:1fr;">
                <div class="form-item">
                    <label for="pwdNewPassword">新密码 *</label>
                    <input class="input" id="pwdNewPassword" maxlength="100" placeholder="请输入新密码">
                </div>
            </div>
            <div class="form-error" id="userPwdError"></div>
        </div>
        <div class="modal-foot">
            <button type="button" class="btn btn-light" id="userPwdCancelBtn">取消</button>
            <button type="button" class="btn btn-primary" id="userPwdSaveBtn">保存</button>
        </div>
    </div>
</div>

<script>window.ctxPath='${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin-panel.js"></script>
<script src="${pageContext.request.contextPath}/js/admin-crud.js"></script>
</body>
</html>
