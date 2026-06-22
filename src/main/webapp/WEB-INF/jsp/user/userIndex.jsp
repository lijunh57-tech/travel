<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>用户管理</title>
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/public.css" media="all">
    <script src="${pageContext.request.contextPath}/lib/layui.js"></script>
</head>
<body>
<div class="layuimini-container">
    <div class="layuimini-main">

        <div class="demoTable">
            <div class="layui-form-item layui-form">
                用户名：
                <div class="layui-inline">
                    <input class="layui-input" name="username" id="username" autocomplete="off">
                </div>
                真实姓名：
                <div class="layui-inline">
                    <input class="layui-input" name="realName" id="realName" autocomplete="off">
                </div>
                手机号：
                <div class="layui-inline">
                    <input class="layui-input" name="phone" id="phone" autocomplete="off">
                </div>
                <button class="layui-btn" data-type="reload">搜索</button>
            </div>
        </div>

        <script type="text/html" id="toolbarDemo">
            <div class="layui-btn-container">
                <button class="layui-btn layui-btn-normal layui-btn-sm data-add-btn" lay-event="add"> 添加 </button>
                <button class="layui-btn layui-btn-sm layui-btn-danger data-delete-btn" lay-event="delete"> 删除 </button>
            </div>
        </script>

        <table class="layui-hide" id="currentTableId" lay-filter="currentTableFilter"></table>

        <script type="text/html" id="currentTableBar">
            <a class="layui-btn layui-btn-normal layui-btn-xs data-count-edit" lay-event="edit">修改</a>
            <a class="layui-btn layui-btn-xs layui-btn-danger data-count-delete" lay-event="delete">删除</a>
            <a class="layui-btn layui-btn-xs layui-btn-primary" lay-event="resetPwd">重置密码</a>
        </script>

        <script type="text/html" id="roleTpl">
            {{# if(d.userRole == 1){ }}
                <span class="layui-badge layui-bg-green">管理员</span>
            {{# } else { }}
                <span class="layui-badge layui-bg-blue">普通用户</span>
            {{# } }}
        </script>

    </div>
</div>

<script>
    layui.use(['form', 'table'], function () {
        var $ = layui.jquery,
            form = layui.form,
            table = layui.table;

        table.render({
            elem: '#currentTableId',
            url: '${pageContext.request.contextPath}/admin/user/userAll',
            toolbar: '#toolbarDemo',
            defaultToolbar: ['filter', 'exports', 'print', {
                title: '提示',
                layEvent: 'LAYTABLE_TIPS',
                icon: 'layui-icon-tips'
            }],
            cols: [[
                {type: "checkbox", width: 50},
                {field: 'userId', width: 100, title: 'ID', sort: true},
                {field: 'username', width: 120, title: '用户名'},
                {field: 'realName', width: 120, title: '真实姓名'},
                {field: 'phone', width: 150, title: '手机号'},
                {templet: '#roleTpl', width: 100, title: '角色'},
                {templet: "<div>{{layui.util.toDateString(d.createTime,'yyyy-MM-dd HH:mm:ss')}}</div>", width: 180, title: '注册时间'},
                {title: '操作', minWidth: 200, toolbar: '#currentTableBar', align: "center"}
            ]],
            limits: [10, 15, 20, 25, 50, 100],
            limit: 15,
            page: true,
            skin: 'line',
            id: 'testReload'
        });

        var $ = layui.$, active = {
            reload: function () {
                var username = $('#username').val();
                var realName = $('#realName').val();
                var phone = $('#phone').val();
                table.reload('testReload', {
                    page: {
                        curr: 1
                    },
                    where: {
                        username: username,
                        realName: realName,
                        phone: phone
                    }
                });
            }
        };

        $('.demoTable .layui-btn').on('click', function () {
            var type = $(this).data('type');
            active[type] ? active[type].call(this) : '';
        });

        table.on('tool(currentTableFilter)', function (obj) {
            var data = obj.data;
            if (obj.event === 'edit') {
                var index = layer.open({
                    title: '修改用户信息',
                    type: 2,
                    shade: 0.2,
                    maxmin: true,
                    shadeClose: true,
                    area: ['60%', '60%'],
                    content: '${pageContext.request.contextPath}/admin/user/queryUserById?userId=' + data.userId,
                });
                $(window).on("resize", function () {
                    layer.full(index);
                });
            } else if (obj.event === 'delete') {
                layer.confirm('确定是否删除', function (index) {
                    deleteInfoByIds(data.userId, index);
                    layer.close(index);
                });
            } else if (obj.event === 'resetPwd') {
                layer.confirm('确定重置密码为123456吗？', function (index) {
                    resetPassword(data.userId, index);
                    layer.close(index);
                });
            }
        });

        function getCheackId(data) {
            var arr = new Array();
            for (var i = 0; i < data.length; i++) {
                arr.push(data[i].userId);
            }
            return arr.join(",");
        };

        function deleteInfoByIds(ids, index) {
            $.ajax({
                url: "${pageContext.request.contextPath}/admin/user/deleteUser",
                type: "POST",
                data: {ids: ids},
                success: function (result) {
                    if (result.code == 0) {
                        layer.msg('删除成功', {
                            icon: 6,
                            time: 500
                        }, function () {
                            parent.window.location.reload();
                            var iframeIndex = parent.layer.getFrameIndex(window.name);
                            parent.layer.close(iframeIndex);
                        });
                    } else {
                        layer.msg("删除失败");
                    }
                }
            })
        };

        function resetPassword(userId, index) {
            $.ajax({
                url: "${pageContext.request.contextPath}/admin/user/resetPassword",
                type: "POST",
                data: {userId: userId},
                success: function (result) {
                    if (result.code == 0) {
                        layer.msg('密码重置成功', {icon: 6});
                    } else {
                        layer.msg("重置失败");
                    }
                }
            })
        };

        table.on('toolbar(currentTableFilter)', function (obj) {
            if (obj.event === 'add') {
                var index = layer.open({
                    title: '添加用户',
                    type: 2,
                    shade: 0.2,
                    maxmin: true,
                    shadeClose: true,
                    area: ['60%', '60%'],
                    content: '${pageContext.request.contextPath}/admin/user/userAdd',
                });
                $(window).on("resize", function () {
                    layer.full(index);
                });
            } else if (obj.event === 'delete') {
                var checkStatus = table.checkStatus(obj.config.id);
                var data = checkStatus.data;
                if (data.length == 0) {
                    layer.msg("请选择要删除的记录信息");
                } else {
                    var ids = getCheackId(data);
                    layer.confirm('确定是否删除', function (index) {
                        deleteInfoByIds(ids, index);
                        layer.close(index);
                    });
                }
            }
        });

    });
</script>

</body>
</html>