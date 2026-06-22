<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>景点管理</title>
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
            <div class="layui-form-item layui-form ">
                景点编号：
                <div class="layui-inline">
                    <input class="layui-input" name="scenicNo" id="scenicNo" autocomplete="off">
                </div>
                景点名称：
                <div class="layui-inline">
                    <input class="layui-input" name="scenicName" id="scenicName" autocomplete="off">
                </div>
                景点分类：
                <div class="layui-inline">
                    <select id="typeId" name="typeId">
                        <option value="">请选择</option>
                    </select>
                </div>
                景点状态：
                <div class="layui-inline">
                    <select id="status" name="status">
                        <option value="">全部</option>
                        <option value="1">已上架</option>
                        <option value="0">已下架</option>
                    </select>
                </div>
                <button class="layui-btn" data-type="reload">搜索</button>
            </div>
        </div>

        <script type="text/html" id="toolbarDemo">
            <div class="layui-btn-container">
                <button class="layui-btn layui-btn-normal layui-btn-sm data-add-btn" lay-event="add"> 添加景点 </button>
                <button class="layui-btn layui-btn-sm layui-btn-danger data-delete-btn" lay-event="delete"> 批量删除 </button>
            </div>
        </script>

        <!--表单，查询出的数据在这里显示-->
        <table class="layui-hide" id="currentTableId" lay-filter="currentTableFilter"></table>

        <script type="text/html" id="currentTableBar">
            <a class="layui-btn layui-btn-normal layui-btn-xs data-count-edit" lay-event="update">修改</a>
            <a class="layui-btn layui-btn-xs layui-btn-danger data-count-delete" lay-event="delete">删除</a>
        </script>

        <!-- 图片预览模板 -->
        <script type="text/html" id="imgTpl">
            <img src="{{ d.scenicImg || '${pageContext.request.contextPath}/images/default.jpg' }}"
                 style="width:50px; height:50px; object-fit:cover;"
                 onerror="this.src='${pageContext.request.contextPath}/images/default.jpg'">
        </script>

        <!-- 价格格式化模板 -->
        <script type="text/html" id="priceTpl">
            {{# if(d.ticketPrice > 0){ }}
                ¥{{ d.ticketPrice.toFixed(2) }}
            {{# } else { }}
                <span style="color:green;">免费</span>
            {{# } }}
        </script>

        <!-- 状态模板 -->
        <script type="text/html" id="statusTpl">
            {{# if(d.status == 1){ }}
                <span class="layui-badge layui-bg-green">已上架</span>
            {{# } else { }}
                <span class="layui-badge layui-bg-gray">已下架</span>
            {{# } }}
        </script>

    </div>
</div>

<script>
    layui.use(['form', 'table'], function () {
        var $ = layui.jquery,
            form = layui.form,
            table = layui.table;

        //动态获取景点类型的数据
        $.get("${pageContext.request.contextPath}/admin/scenic/types", {}, function (data) {
            var list = data.data;
            var select = document.getElementById("typeId");
            if (list != null && list.length > 0) {
                for (var i = 0; i < list.length; i++) {
                    var option = document.createElement("option");
                    option.setAttribute("value", list[i].typeId);
                    option.innerText = list[i].typeName;
                    select.appendChild(option);
                }
            }
            form.render('select');
        }, "json")

        table.render({
            elem: '#currentTableId',
            url: '${pageContext.request.contextPath}/admin/scenic/list',
            toolbar: '#toolbarDemo',
            defaultToolbar: ['filter', 'exports', 'print', {
                title: '提示',
                layEvent: 'LAYTABLE_TIPS',
                icon: 'layui-icon-tips'
            }],
            cols: [[
                {type: "checkbox", width: 50},
                {field: 'scenicId', width: 80, title: 'ID', sort: true},
                {field: 'scenicNo', width: 120, title: '景点编号'},
                {field: 'scenicName', width: 120, title: '景点名称'},
                {templet: '<div>{{d.scenicType ? d.scenicType.typeName : "未分类"}}</div>', width: 100, title: '景点类型'},
                {field: 'city', width: 100, title: '城市'},
                {field: 'address', width: 200, title: '地址'},
                {templet: '#priceTpl', width: 100, title: '门票价格'},
                {templet: '#imgTpl', width: 80, title: '图片'},
                {templet: '#statusTpl', width: 100, title: '状态'},
                {field: 'clickCount', width: 80, title: '点击量'},
                {title: '操作', minWidth: 150, toolbar: '#currentTableBar', align: "center"}
            ]],
            limits: [10, 15, 20, 25, 50, 100],
            limit: 15,
            page: true,
            skin: 'line',
            id: 'testReload'
        });

        var $ = layui.$, active = {
            reload: function () {
                var scenicName = $('#scenicName').val();
                var scenicNo = $('#scenicNo').val();
                var typeId = $('#typeId').val();
                var status = $('#status').val();
                //执行重载
                table.reload('testReload', {
                    page: {
                        curr: 1 //重新从第 1 页开始
                    },
                    where: {
                        scenicName: scenicName,
                        scenicNo: scenicNo,
                        typeId: typeId,
                        status: status
                    }
                });
            }
        };

        $('.demoTable .layui-btn').on('click', function () {
            var type = $(this).data('type');
            active[type] ? active[type].call(this) : '';
        });

        /**
         * tool操作栏监听事件
         */
        table.on('tool(currentTableFilter)', function (obj) {
            var data = obj.data;
            if (obj.event === 'update') {  // 监听修改操作
                var index = layer.open({
                    title: '修改景点信息',
                    type: 2,
                    shade: 0.2,
                    maxmin: true,
                    shadeClose: true,
                    area: ['100%', '100%'],
                    content: '${pageContext.request.contextPath}/admin/updateScenic?id=' + data.scenicId,
                });
                $(window).on("resize", function () {
                    layer.full(index);
                });
            } else if (obj.event === 'delete') {  // 监听删除操作
                layer.confirm('确定是否删除景点【' + data.scenicName + '】？', function (index) {
                    //调用删除功能
                    deleteInfoByIds(data.scenicId, index);
                    layer.close(index);
                });
            }
        });

        //监听表格复选框选择
        table.on('checkbox(currentTableFilter)', function (obj) {
            console.log(obj)
        });

        /**
         * 获取选中记录的id信息
         */
        function getCheackId(data) {
            var arr = new Array();
            for (var i = 0; i < data.length; i++) {
                arr.push(data[i].scenicId);
            }
            //拼接id,变成一个字符串
            return arr.join(",");
        };

        /**
         * 提交删除功能
         */
        function deleteInfoByIds(ids, index) {
            //向后台发送请求
            $.ajax({
                url: "${pageContext.request.contextPath}/admin/scenic/delete",
                type: "POST",
                data: {ids: ids},
                success: function (result) {
                    if (result.code == 0) {//如果成功
                        layer.msg('删除成功', {
                            icon: 6,
                            time: 500
                        }, function () {
                            parent.window.location.reload();
                            var iframeIndex = parent.layer.getFrameIndex(window.name);
                            parent.layer.close(iframeIndex);
                        });
                    } else {
                        layer.msg(result.msg || "删除失败");
                    }
                }
            })
        };

        /**
         * toolbar栏监听事件
         */
        table.on('toolbar(currentTableFilter)', function (obj) {
            if (obj.event === 'add') {  // 监听添加操作
                var index = layer.open({
                    title: '添加景点',
                    type: 2,
                    shade: 0.2,
                    maxmin: true,
                    shadeClose: true,
                    area: ['100%', '100%'],
                    content: '${pageContext.request.contextPath}/admin/scenicAdd',
                });
                $(window).on("resize", function () {
                    layer.full(index);
                });
            } else if (obj.event === 'delete') {
                //获取选中的记录信息
                var checkStatus = table.checkStatus(obj.config.id);
                var data = checkStatus.data;
                if (data.length == 0) {//如果没有选中信息
                    layer.msg("请选择要删除的记录信息");
                } else {
                    //获取记录信息的id集合,拼接的ids
                    var ids = getCheackId(data);
                    layer.confirm('确定是否删除选中的' + data.length + '个景点？', function (index) {
                        //调用删除功能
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