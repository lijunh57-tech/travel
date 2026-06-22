(function () {
    function byId(id) { return document.getElementById(id); }

    var toggleBtn = byId('menuToggle');
    var sidebar = byId('adminSidebar');

    if (toggleBtn && sidebar) {
        toggleBtn.addEventListener('click', function () {
            sidebar.classList.toggle('open');
        });
    }

    var logoutBtn = byId('logoutBtn');
    if (logoutBtn) {
        logoutBtn.addEventListener('click', function () {
            if (confirm('确认退出登录吗？')) {
                window.location.href = window.ctxPath + '/logout';
            }
        });
    }

    var gotoVisitorBtn = byId('gotoVisitorBtn');
    if (gotoVisitorBtn) {
        gotoVisitorBtn.addEventListener('click', function () {
            window.location.href = window.ctxPath + '/visitor/index';
        });
    }

    var module = document.body.getAttribute('data-module');
    if (module) {
        var active = document.querySelector('.menu-item[data-module="' + module + '"]');
        if (active) {
            active.classList.add('active');
        }
    }

    document.addEventListener('click', function (e) {
        var target = e.target.closest('[data-href]');
        if (!target) {
            return;
        }
        var href = target.getAttribute('data-href');
        if (href) {
            window.location.href = href;
        }
    });
})();
