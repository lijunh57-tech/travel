<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>欢迎页 - 旅游景点管理系统</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- 引入CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/layui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/layui-custom.css">
    <style>
        .welcome-container {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .welcome-box {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 50px;
            text-align: center;
            max-width: 600px;
            width: 100%;
            animation: fadeIn 1s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .welcome-icon {
            font-size: 80px;
            color: #667eea;
            margin-bottom: 30px;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        .welcome-title {
            font-size: 36px;
            color: #333;
            margin-bottom: 20px;
            font-weight: 700;
        }

        .welcome-subtitle {
            font-size: 18px;
            color: #666;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .welcome-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin-top: 40px;
        }

        .welcome-btn {
            padding: 15px 40px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 50px;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 10px;
            justify-content: center;
        }

        .welcome-btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .welcome-btn-primary:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }

        .welcome-btn-secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .welcome-btn-secondary:hover {
            background: #667eea;
            color: white;
            transform: translateY(-5px);
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            margin: 40px 0;
        }

        .feature-item {
            padding: 20px;
            border-radius: 10px;
            background: #f8f9fa;
            transition: all 0.3s;
        }

        .feature-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            background: white;
        }

        .feature-icon {
            font-size: 40px;
            color: #667eea;
            margin-bottom: 15px;
        }

        .feature-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
            color: #333;
        }

        .feature-desc {
            font-size: 14px;
            color: #666;
            line-height: 1.5;
        }
    </style>
</head>
<body>
    <div class="welcome-container">
        <div class="welcome-box">
            <div class="welcome-icon">
                <i class="fas fa-map-marked-alt"></i>
            </div>

            <h1 class="welcome-title">欢迎使用旅游景点管理系统</h1>

            <p class="welcome-subtitle">
                探索世界美景，记录旅行足迹<br>
                为您提供全方位的景点管理和导览服务
            </p>

            <div class="features-grid">
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h3 class="feature-title">智能搜索</h3>
                    <p class="feature-desc">快速查找您感兴趣的景点信息</p>
                </div>

                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-route"></i>
                    </div>
                    <h3 class="feature-title">路线规划</h3>
                    <p class="feature-desc">为您规划最佳游览路线</p>
                </div>

                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-headset"></i>
                    </div>
                    <h3 class="feature-title">语音导览</h3>
                    <p class="feature-desc">专业语音讲解，了解景点故事</p>
                </div>
            </div>

            <div class="welcome-buttons">
                <button class="welcome-btn welcome-btn-primary" onclick="goToLogin()">
                    <i class="fas fa-sign-in-alt"></i>
                    立即登录
                </button>

                <button class="welcome-btn welcome-btn-secondary" onclick="viewDemo()">
                    <i class="fas fa-play-circle"></i>
                    查看演示
                </button>
            </div>
        </div>
    </div>

    <script>
        function goToLogin() {
            window.location.href = '${pageContext.request.contextPath}/login';
        }

        function viewDemo() {
            alert('演示功能即将上线，敬请期待！');
        }

        // 添加背景粒子效果
        document.addEventListener('DOMContentLoaded', function() {
            createParticles();
        });

        function createParticles() {
            const container = document.querySelector('.welcome-container');
            for (let i = 0; i < 50; i++) {
                const particle = document.createElement('div');
                particle.style.position = 'absolute';
                particle.style.width = Math.random() * 10 + 5 + 'px';
                particle.style.height = particle.style.width;
                particle.style.background = 'rgba(255, 255, 255, ' + (Math.random() * 0.3 + 0.1) + ')';
                particle.style.borderRadius = '50%';
                particle.style.left = Math.random() * 100 + 'vw';
                particle.style.top = Math.random() * 100 + 'vh';
                particle.style.zIndex = '-1';

                // 动画
                particle.animate([
                    { transform: 'translateY(0px)', opacity: 0 },
                    { transform: 'translateY(-20px)', opacity: 1 },
                    { transform: 'translateY(-100vh)', opacity: 0 }
                ], {
                    duration: Math.random() * 3000 + 2000,
                    delay: Math.random() * 5000,
                    iterations: Infinity
                });

                container.appendChild(particle);
            }
        }
    </script>

    <!-- Font Awesome 图标 -->
    <script src="${pageContext.request.contextPath}/lib/font-awesome.min.js"></script>
</body>
</html>