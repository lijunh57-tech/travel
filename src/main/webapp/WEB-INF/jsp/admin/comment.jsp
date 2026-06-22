<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>评论管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-module="comment">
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
        <div class="page-head"><h1 class="page-title">评论管理</h1><div class="breadcrumb">首页 / 评论管理</div></div>

        <section class="card">
            <div class="card-body">
                <div class="toolbar">
                    <input class="input" id="scenicNameInput" placeholder="景点名称">
                    <input class="input" id="usernameInput" placeholder="用户名">
                    <button class="btn btn-primary" id="commentSearchBtn">搜索</button>
                    <button class="btn btn-light" id="commentResetBtn">重置</button>
                </div>
            </div>
        </section>

        <section class="card">
            <div class="card-header"><h3 class="card-title">评论列表</h3></div>
            <div class="card-body table-wrap">
                <table class="table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>景点名称</th>
                        <th>用户</th>
                        <th>评分</th>
                        <th>评论内容</th>
                        <th>评论时间</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody id="commentTableBody"></tbody>
                </table>
                <div class="pagination" id="commentPagination"></div>
            </div>
        </section>
    </main>
</div>

<script src="${pageContext.request.contextPath}/lib/jquery-3.6.4.min.js"></script>
<script src="${pageContext.request.contextPath}/lib/layui.js"></script>
<script>
(function() {
    var ctxPath = '${pageContext.request.contextPath}';
    var currentPage = 1;
    var pageSize = 10;
    var totalCount = 0;

    $(function() {
        // 侧边栏菜单高亮
        $('.menu-item[data-module="comment"]').addClass('active');
        
        // 加载评论列表
        loadCommentList();
        
        // 搜索按钮
        $('#commentSearchBtn').click(function() {
            currentPage = 1;
            loadCommentList();
        });
        
        // 重置按钮
        $('#commentResetBtn').click(function() {
            $('#scenicNameInput').val('');
            $('#usernameInput').val('');
            currentPage = 1;
            loadCommentList();
        });
        
        // 退出按钮
        $('#logoutBtn').click(function() {
            if (confirm('确定要退出吗？')) {
                window.location.href = ctxPath + '/logout';
            }
        });
        
        // 游客界面按钮
        $('#gotoVisitorBtn').click(function() {
            window.location.href = ctxPath + '/visitor/index';
        });
        
        // 侧边栏折叠
        $('#menuToggle').click(function() {
            $('.admin-layout').toggleClass('collapsed');
        });
    });

    // 加载评论列表
    function loadCommentList() {
        var scenicName = $('#scenicNameInput').val();
        var username = $('#usernameInput').val();
        
        $.ajax({
            url: ctxPath + '/comment/admin/all',
            type: 'GET',
            success: function(res) {
                if (res && res.code === 200) {
                    var allComments = res.data || [];
                    // 客户端过滤
                    var filteredComments = allComments;
                    if (scenicName) {
                        filteredComments = filteredComments.filter(function(c) {
                            return c.scenicName && c.scenicName.toLowerCase().includes(scenicName.toLowerCase());
                        });
                    }
                    if (username) {
                        filteredComments = filteredComments.filter(function(c) {
                            var name = c.realName || c.username || '';
                            return name.toLowerCase().includes(username.toLowerCase());
                        });
                    }
                    totalCount = filteredComments.length;
                    // 分页
                    var start = (currentPage - 1) * pageSize;
                    var pagedComments = filteredComments.slice(start, start + pageSize);
                    renderCommentTable(pagedComments);
                    renderPagination();
                }
            },
            error: function() {
                layer.msg('加载评论失败', { icon: 2 });
            }
        });
    }

    // 渲染评论表格
    function renderCommentTable(comments) {
        var tbody = $('#commentTableBody');
        if (!comments || comments.length === 0) {
            tbody.html('<tr><td colspan="7" style="text-align:center;color:#999;">暂无评论数据</td></tr>');
            return;
        }
        
        var html = '';
        comments.forEach(function(comment) {
            var stars = '';
            for (var i = 1; i <= 5; i++) {
                stars += '<span style="color:' + (i <= comment.rating ? '#ff9800' : '#ddd') + ';">★</span>';
            }
            var username = comment.realName || comment.username || '匿名用户';
            var scenicName = comment.scenicName || '未知景点';
            var content = comment.commentContent || '';
            var time = comment.commentTime ? comment.commentTime.substring(0, 19) : '';
            
            html += '<tr>' +
                '<td>' + comment.commentId + '</td>' +
                '<td>' + escapeHtml(scenicName) + '</td>' +
                '<td>' + escapeHtml(username) + '</td>' +
                '<td>' + stars + '</td>' +
                '<td title="' + escapeHtml(content) + '">' + (content.length > 30 ? content.substring(0, 30) + '...' : escapeHtml(content)) + '</td>' +
                '<td>' + time + '</td>' +
                '<td><button class="btn btn-danger btn-sm" onclick="deleteComment(' + comment.commentId + ')">删除</button></td>' +
            '</tr>';
        });
        tbody.html(html);
    }

    // 渲染分页
    function renderPagination() {
        var totalPages = Math.ceil(totalCount / pageSize);
        var html = '';
        if (totalPages <= 1) {
            $('#commentPagination').html('');
            return;
        }
        
        html += '<button class="btn btn-light btn-sm" ' + (currentPage === 1 ? 'disabled' : 'onclick="goToPage(' + (currentPage - 1) + ')"') + '>上一页</button>';
        html += '<span class="page-info">第 ' + currentPage + ' / ' + totalPages + ' 页 (共 ' + totalCount + ' 条)</span>';
        html += '<button class="btn btn-light btn-sm" ' + (currentPage === totalPages ? 'disabled' : 'onclick="goToPage(' + (currentPage + 1) + ')"') + '>下一页</button>';
        
        $('#commentPagination').html(html);
    }

    // 跳转页面
    window.goToPage = function(page) {
        currentPage = page;
        loadCommentList();
    };

    // 删除评论
    window.deleteComment = function(commentId) {
        if (!confirm('确定要删除这条评论吗？')) {
            return;
        }
        
        $.ajax({
            url: ctxPath + '/comment/admin/delete',
            type: 'POST',
            data: { commentId: commentId },
            success: function(res) {
                if (res && res.code === 200) {
                    layer.msg('删除成功', { icon: 1 });
                    loadCommentList();
                } else {
                    layer.msg((res && res.msg) ? res.msg : '删除失败', { icon: 2 });
                }
            },
            error: function() {
                layer.msg('网络异常', { icon: 2 });
            }
        });
    };

    // HTML转义
    function escapeHtml(text) {
        if (!text) return '';
        return text.replace(/&/g, '&')
            .replace(/</g, '<')
            .replace(/>/g, '>')
            .replace(/"/g, '"');
    }
})();
</script>
</body>
</html>