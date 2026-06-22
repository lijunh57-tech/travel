// login.js - 登录页面JavaScript功能

// 选择用户类型
function selectUserType(type) {
    document.getElementById('userType').value = type;

    // 更新按钮样式
    var buttons = document.querySelectorAll('.user-type-btn');
    buttons.forEach(function(btn) {
        btn.classList.remove('active');
    });

    event.target.closest('.user-type-btn').classList.add('active');
}

// 页面加载时设置默认类型
window.addEventListener('DOMContentLoaded', function() {
    var urlParams = new URLSearchParams(window.location.search);
    var type = urlParams.get('type');
    if (type) {
        // 模拟点击事件来设置类型
        var buttons = document.querySelectorAll('.user-type-btn');
        var targetBtn = null;
        buttons.forEach(function(btn) {
            if (btn.getAttribute('onclick') && btn.getAttribute('onclick').includes('selectUserType(' + type + ')')) {
                targetBtn = btn;
            }
        });
        if (targetBtn) {
            selectUserType(parseInt(type));
        }
    }
});