<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>注册 - 旅游景点管理系统</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/layui-custom.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/font-awesome.min.css">
    <style>
        .register-form-group {
            margin-bottom: 20px;
        }
        .register-form-group label {
            display: block;
            margin-bottom: 8px;
            color: white;
            font-size: 14px;
        }
        .register-link {
            text-align: center;
            margin-top: 15px;
        }
        .register-link a {
            color: #667eea;
            text-decoration: none;
        }
        .register-link a:hover {
            text-decoration: underline;
        }
        .password-hint {
            font-size: 12px;
            color: rgba(255,255,255,0.7);
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <!-- 背景图片 -->
    <div class="bg-animation" style="background-image: url('${pageContext.request.contextPath}/images/loginbg.jpg'); background-size: cover; background-position: center; background-repeat: no-repeat;">
    </div>

    <div class="login-wrapper">
        <div class="login-box">
            <div class="login-header">
                <h1><i class="fas fa-user-plus"></i> 用户注册</h1>
                <p>加入我们，探索世界美景</p>
            </div>

            <div class="login-body">
                <%-- 错误提示 --%>
                <c:if test="${not empty msg}">
                    <div class="error-message">
                        <i class="fas fa-exclamation-circle"></i> ${msg}
                    </div>
                </c:if>

                <form id="registerForm" action="${pageContext.request.contextPath}/register" method="post">
                    <%-- 用户名 --%>
                    <div class="form-group">
                        <input type="text"
                               name="username"
                               id="username"
                               class="form-control"
                               placeholder="请输入用户名"
                               required
                               autofocus>
                    </div>

                    <%-- 密码 --%>
                    <div class="form-group">
                        <input type="password"
                               name="password"
                               id="password"
                               class="form-control"
                               placeholder="请输入密码（至少6位）"
                               required>
                        <div class="password-hint">密码长度不少于6位</div>
                    </div>

                    <%-- 确认密码 --%>
                    <div class="form-group">
                        <input type="password"
                               name="confirmPassword"
                               id="confirmPassword"
                               class="form-control"
                               placeholder="请再次输入密码"
                               required>
                    </div>

                    <%-- 真实姓名 --%>
                    <div class="form-group">
                        <input type="text"
                               name="realName"
                               class="form-control"
                               placeholder="请输入真实姓名（选填）">
                    </div>

                    <%-- 手机号 --%>
                    <div class="form-group">
                        <input type="tel"
                               name="phone"
                               id="phone"
                               class="form-control"
                               placeholder="请输入手机号（选填）">
                    </div>

                    <%-- 用户类型 --%>
                    <div class="user-type-selector">
                        <div class="user-type-btn active" onclick="selectUserType(0)">
                            <i class="fas fa-user"></i>
                            <span>游客</span>
                        </div>
                        <div class="user-type-btn" onclick="selectUserType(1)">
                            <i class="fas fa-user-shield"></i>
                            <span>管理员</span>
                        </div>
                        <input type="hidden" name="userRole" id="userType" value="0">
                    </div>

                    <%-- 注册按钮 --%>
                    <button type="button" class="login-btn" onclick="submitRegister()">
                        <i class="fas fa-user-plus"></i> 立即注册
                    </button>
                </form>

                <div class="register-link">
                    <p>已有账号？<a href="${pageContext.request.contextPath}/login">立即登录</a></p>
                </div>

                <div class="login-footer">
                    <p>© 2026 旅游景点管理系统 </p>
                </div>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/lib/jquery-3.6.4.min.js"></script>
    <script src="${pageContext.request.contextPath}/lib/layui.js"></script>
    <script>
        layui.use(['layer'], function () {
            window.layer = layui.layer;
        });
    </script>
    <script>
        // 选择用户类型
        function selectUserType(type) {
            document.getElementById('userType').value = type;
            var buttons = document.querySelectorAll('.user-type-btn');
            buttons.forEach(function(btn) {
                btn.classList.remove('active');
            });
            event.target.closest('.user-type-btn').classList.add('active');
        }

        // 提交注册
        function submitRegister() {
            var username = $('#username').val().trim();
            var password = $('#password').val();
            var confirmPassword = $('#confirmPassword').val();
            var phone = $('#phone').val().trim();

            // 验证用户名
            if (username === '') {
                layer.msg('用户名不能为空', {icon: 2});
                return;
            }
            if (username.length < 3 || username.length > 20) {
                layer.msg('用户名长度应在3-20个字符之间', {icon: 2});
                return;
            }

            // 验证密码
            if (password === '') {
                layer.msg('密码不能为空', {icon: 2});
                return;
            }
            if (password.length < 6) {
                layer.msg('密码长度不能少于6位', {icon: 2});
                return;
            }

            // 验证确认密码
            if (password !== confirmPassword) {
                layer.msg('两次输入的密码不一致', {icon: 2});
                return;
            }

            // 验证手机号（如果有填写）
            if (phone !== '') {
                var phoneRegex = /^1[3-9]\d{9}$/;
                if (!phoneRegex.test(phone)) {
                    layer.msg('请输入正确的手机号码', {icon: 2});
                    return;
                }
            }

            // 提交表单
            $.ajax({
                url: '${pageContext.request.contextPath}/register',
                type: 'POST',
                data: {
                    username: username,
                    password: password,
                    confirmPassword: confirmPassword,
                    realName: $('#registerForm input[name="realName"]').val().trim(),
                    phone: phone,
                    userRole: $('#userType').val()
                },
                dataType: 'json',
                success: function(result) {
                    if (result.code === 200) {
                        layer.msg('注册成功，正在跳转登录页...', {icon: 1, time: 1500}, function() {
                            window.location.href = '${pageContext.request.contextPath}/login';
                        });
                    } else {
                        layer.msg(result.msg || '注册失败', {icon: 2});
                    }
                },
                error: function() {
                    layer.msg('网络错误，请稍后重试', {icon: 2});
                }
            });
        }
    </script>
</body>
</html>
