<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>鏅偣缁熻鏁版嵁</title>
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/public.css" media="all">
</head>
<body>
<div class="layuimini-container">
    <div class="layuimini-min">
        <div class="layui-col-md12">
            <div class="layui-card">
                <div class="layui-card-body">
                    <div id="main" style="width: 100%;min-height:500px"></div>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/lib/layui.js"></script>
<script src="${pageContext.request.contextPath}/js/lay-config.js?v=1.0.4" charset="utf-8"></script>
<script>
    // JSTL数据 - 运行时候由服务器渲染
    var legendData = eval('[<c:forEach items="${list}" var="type" varStatus="status">"${type.name}"<c:if test="${!status.last}">,</c:if></c:forEach>]');
    var chartData = eval('[<c:forEach items="${list}" var="type" varStatus="status">{"value":${type.counts},"name":"${type.name}"}<c:if test="${!status.last}">,</c:if></c:forEach>]');
    
    layui.use(['layer', 'miniTab','echarts'], function () {
        var $ = layui.jquery,
            layer = layui.layer,
            miniTab = layui.miniTab,
            echarts = layui.echarts;

        layui.use(['echarts'], function () {
            var echarts = layui.echarts,
                $ = layui.jquery;
            console.log(echarts);
            var myChart = echarts.init(document.getElementById('main'));

            var option = {
                title: {
                    text: '鏅偣鐐瑰嚮閲忕粺璁?',
                    subtext: '鍚勬櫙鐐硅闂儹搴?',
                    left: 'center'
                },
                tooltip: {
                    trigger: 'item',
                    formatter: '{a} <br/>{b} : {c} ({d}%)'
                },
                legend: {
                    orient: 'vertical',
                    left: 'left',
                    data: legendData
                },
                series: [
                    {
                        name: '鏅偣鐑害',
                        type: 'pie',
                        radius: '55%',
                        center: ['50%', '60%'],
                        data: chartData,
                        emphasis: {
                            itemStyle: {
                                shadowBlur: 10,
                                shadowOffsetX: 0,
                                shadowColor: 'rgba(0, 0, 0, 0.5)'
                            }
                        }
                    }
                ]
            };

            myChart.setOption(option);

            $(window).resize(function() {
                myChart.resize();
            });
        });
    });
</script>
</body>
</html>
