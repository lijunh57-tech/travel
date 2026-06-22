<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core" %>

<html>
<head>
    <meta charset="utf-8">
    <title>添加景点</title>
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/public.css" media="all">
    <style>
        body {
            background-color: #ffffff;
        }
    </style>
</head>
<body>
<div class="layui-form layuimini-form">
    <div class="layui-form-item">
        <label class="layui-form-label required">景点名称</label>
        <div class="layui-input-block">
            <input type="text" name="scenicName" lay-verify="required" lay-reqtext="景点名称不能为空" placeholder="请输入景点名称" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label required">景点编号</label>
        <div class="layui-input-block">
            <input type="text" name="scenicNo" lay-verify="required" lay-reqtext="景点编号不能为空" placeholder="请输入景点编号" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label required">景点类别</label>
        <div class="layui-input-block">
            <select name="typeId" id="typeId" lay-verify="required">
                <option value="">请选择</option>
            </select>
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label required">所在城市</label>
        <div class="layui-input-block">
            <input type="text" name="city" lay-verify="required" placeholder="请输入所在城市" class="layui-input" autocomplete="off">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label required">详细地址</label>
        <div class="layui-input-block">
            <input type="text" name="address" lay-verify="required" placeholder="请输入详细地址" class="layui-input" autocomplete="off">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label required">开放时间</label>
        <div class="layui-input-block">
            <input type="text" name="openingHours" placeholder="例如：08:00-18:00" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label required">门票价格</label>
        <div class="layui-input-block">
            <input type="number" name="ticketPrice" step="0.01" placeholder="请输入门票价格" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label">联系电话</label>
        <div class="layui-input-block">
            <input type="text" name="contactPhone" placeholder="请输入联系电话" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label">建议游玩时长</label>
        <div class="layui-input-block">
            <input type="text" name="visitDuration" placeholder="例如：2-3小时" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label">最佳游玩季节</label>
        <div class="layui-input-block">
            <input type="text" name="bestSeason" placeholder="例如：春秋季" autocomplete="off" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label">景点图片</label>
        <div class="layui-input-block">
            <input type="file" name="imageFile" accept="image/*" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item">
        <label class="layui-form-label">语音讲解</label>
        <div class="layui-input-block">
            <input type="file" name="audioFile" accept="audio/*" class="layui-input">
        </div>
    </div>

    <div class="layui-form-item layui-form-text">
        <label class="layui-form-label">景点介绍</label>
        <div class="layui-input-block">
            <textarea name="scenicDesc" class="layui-textarea" placeholder="请输入景点详细介绍"></textarea>
        </div>
    </div>

    <div class="layui-form-item">
        <div class="layui-input-block">
            <button class="layui-btn layui-btn-normal" lay-submit lay-filter="saveBtn">确认保存</button>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/lib/layui.js"></script>
<script>
    layui.use(['form'], function () {
        var form = layui.form,
            layer = layui.layer,
            $ = layui.$;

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

        //监听提交
        form.on('submit(saveBtn)', function (data) {
            var formData = new FormData();
            var formFields = data.field;

            // 添加表单字段
            for (var key in formFields) {
                formData.append(key, formFields[key]);
            }

            // 添加文件
            var imageFile = $('input[name="imageFile"]')[0].files[0];
            if (imageFile) {
                formData.append('imageFile', imageFile);
            }

            var audioFile = $('input[name="audioFile"]')[0].files[0];
            if (audioFile) {
                formData.append('audioFile', audioFile);
            }

            //向后台发送数据提交添加
            $.ajax({
                url: "${pageContext.request.contextPath}/admin/scenic/add",
                type: "POST",
                data: formData,
                processData: false,
                contentType: false,
                success: function (result) {
                    if (result.code == 0) {//如果成功
                        layer.msg('添加成功', {
                            icon: 6,
                            time: 500
                        }, function () {
                            parent.window.location.reload();
                            var iframeIndex = parent.layer.getFrameIndex(window.name);
                            parent.layer.close(iframeIndex);
                        })
                    } else {
                        layer.msg(result.msg || "添加失败");
                    }
                },
                error: function () {
                    layer.msg("网络错误");
                }
            })
            return false;
        });

    });
</script>
</body>
</html>