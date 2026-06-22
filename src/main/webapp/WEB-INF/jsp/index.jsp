<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--<%
    String path=request.getContextPath();
    String basePath=request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>鏃呮父鏅偣绠＄悊绯荤粺</title>
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
    <meta http-equiv="Access-Control-Allow-Origin" content="*">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <meta name="apple-mobile-web-app-status-bar-style" content="black">
    <meta name="apple-mobile-web-app-capable" content="yes">
    <meta name="format-detection" content="telephone=no">
    <link rel="icon" href="${pageContext.request.contextPath}/images/favicon.ico">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/layuimini.css?v=2.0.4" media="all">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/themes/default.css" media="all">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/font-awesome-4.7.0/css/font-awesome.min.css" media="all">
    <!--[if lt IE 9]>
    <script src="${pageContext.request.contextPath}/lib/html5.min.js"></script>
    <script src="${pageContext.request.contextPath}/lib/respond.min.js"></script>
    <![endif]-->
    <style id="layuimini-bg-color">
    </style>
</head>
<body class="layui-layout-body layuimini-all">
<div class="layui-layout layui-layout-admin">

    <div class="layui-header header">
        <div class="layui-logo layuimini-logo"></div>

        <div class="layuimini-header-content" >
            <a>
                <div class="layuimini-tool"><i title="灞曞紑" class="fa fa-outdent" data-side-fold="1"></i></div>
            </a>

            <!--鐢佃剳绔ご閮ㄨ彍鍗?->
            <ul class="layui-nav layui-layout-left layuimini-header-menu layuimini-menu-header-pc layuimini-pc-show">
            </ul>

            <!--鎵嬫満绔ご閮ㄨ彍鍗?->
            <ul class="layui-nav layui-layout-left layuimini-header-menu layuimini-mobile-show">
                <li class="layui-nav-item">
                    <a href="javascript:;"><i class="fa fa-list-ul"></i> 閫夋嫨妯″潡</a>
                    <dl class="layui-nav-child layuimini-menu-header-mobile">
                    </dl>
                </li>
            </ul>

            <ul class="layui-nav layui-layout-right ">

                <li class="layui-nav-item" lay-unselect>
                    <a href="javascript:;" data-refresh="鍒锋柊"><i class="fa fa-refresh"></i></a>
                </li>
                <li class="layui-nav-item" lay-unselect>
                    <a href="javascript:;" data-clear="娓呯悊" class="layuimini-clear"><i class="fa fa-trash-o"></i></a>
                </li>
                <li class="layui-nav-item mobile layui-hide-xs" lay-unselect>
                    <a href="javascript:;" data-check-screen="full"><i class="fa fa-arrows-alt"></i></a>
                </li>
                <li class="layui-nav-item layuimini-setting">
                    <a href="javascript:;"><span style="color: #BBBBBB">${sessionScope.user.username}</span></a>
                    <dl class="layui-nav-child">
                        <dd>
                            <a href="#" layuimini-content-href="${pageContext.request.contextPath}/updatePassword" data-title="淇敼瀵嗙爜" data-icon="fa fa-gears">淇敼瀵嗙爜</a>
                        </dd>
                        <dd>
                            <hr>
                        </dd>
                        <dd>
                            <a href="#" class="loginOut">閫€鍑虹櫥褰?/a>
                        </dd>
                    </dl>
                </li>

            </ul>
        </div>
    </div>

    <!--鏃犻檺鏋佸乏渚ц彍鍗?鍔熻兘绠＄悊)-->
    <div class="layui-side layui-bg-black layuimini-menu-left">
    </div>

    <!--鍒濆鍖栧姞杞藉眰-->
    <div class="layuimini-loader">
        <div class="layuimini-loader-inner"></div>
    </div>

    <!--鎵嬫満绔伄缃╁眰-->
    <div class="layuimini-make"></div>

    <!-- 绉诲姩瀵艰埅 -->
    <div class="layuimini-site-mobile"><i class="layui-icon">顦?/i></div>

    <div class="layui-body">

        <div class="layuimini-tab layui-tab-rollTool layui-tab" lay-filter="layuiminiTab" lay-allowclose="true">
            <ul class="layui-tab-title">
                <li class="layui-this" id="layuiminiHomeTabId" lay-id=""></li>
            </ul>
            <div class="layui-tab-control">
                <li class="layuimini-tab-roll-left layui-icon layui-icon-left"></li>
                <li class="layuimini-tab-roll-right layui-icon layui-icon-right"></li>
                <li class="layui-tab-tool layui-icon layui-icon-down">
                    <ul class="layui-nav close-box">
                        <li class="layui-nav-item">
                            <a href="javascript:;"><span class="layui-nav-more"></span></a>
                            <dl class="layui-nav-child">
                                <dd><a href="javascript:;" layuimini-tab-close="current">鍏?闂?褰?鍓?/a></dd>
                                <dd><a href="javascript:;" layuimini-tab-close="other">鍏?闂?鍏?浠?/a></dd>
                                <dd><a href="javascript:;" layuimini-tab-close="all">鍏?闂?鍏?閮?/a></dd>
                            </dl>
                        </li>
                    </ul>
                </li>
            </div>
            <div class="layui-tab-content">
                <div id="layuiminiHomeTabIframe" class="layui-tab-item layui-show"></div>
            </div>
        </div>

    </div>
</div>
<script src="${pageContext.request.contextPath}/lib/layui.js"></script>
<script src="${pageContext.request.contextPath}/js/lay-config.js?v=2.0.0" charset="utf-8"></script>
<script>
    layui.use(['jquery', 'layer', 'miniAdmin'], function () {
        var $ = layui.jquery,
            layer = layui.layer,
            miniAdmin = layui.miniAdmin;

        var iniUrl = "${sessionScope.type.equals('reader') ? pageContext.request.contextPath.concat('/api/init2.json') : pageContext.request.contextPath.concat('/api/init.json')}";
        var options = {
            iniUrl: iniUrl,

            clearUrl: "${pageContext.request.contextPath}/api/clear.json", // 缓存清理接口
            urlHashLocation: true,      // 是否打开hash定位
            bgColorDefault: false,      // 主题默认配置
            menuChildOpen: true,       // 是否默认展开菜单
            loadingTime: 0,             // 初始化加载时间
            pageAnim: true,             // iframe窗口动画
            maxTabNum: 20,              // 链接个数限制
        };

        miniAdmin.render(options);

        $('.loginOut').on("click", function () {
            layer.msg('退出登录成功',  {
                icon: 6,
                time: 500
            },function () {
                window.location = '${pageContext.request.contextPath}/loginOut';
            });
        });
    });
</script>
</body>
</html>



