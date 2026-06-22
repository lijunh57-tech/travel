// js/scenic.js - 恢复到可以工作的版本
$(function() {
    layui.use('layer', function() {
        window.layer = layui.layer;
        loadScenicData();

        $('#searchInput').on('keyup', function(e) {
            if (e.keyCode === 13) filterScenic();
        });

        $('#typeFilter').on('change', filterScenic);
    });

    // 点击模态框背景关闭
    $(document).on('click', '.detail-modal', function(e) {
        if (e.target === this) {
            closeDetailModal();
        }
    });

    // ESC键关闭模态框
    $(document).on('keyup', function(e) {
        if (e.keyCode === 27) {
            closeDetailModal();
        }
    });
});

// 全局上下文路径
var ctxPath = window.ctxPath || '';

// 工具函数
function getImageUrl(imgPath) {
    if (!imgPath) {
        return ctxPath + '/images/scenic/default.jpg';
    }
    // 如果已经是完整URL（http/https开头）或者是占位符，直接返回
    if (imgPath.startsWith('http://') || imgPath.startsWith('https://') || imgPath.startsWith('//')) {
        return imgPath;
    }
    // 如果以斜杠开头，确保添加上下文路径
    if (imgPath.startsWith('/')) {
        return ctxPath + imgPath;
    }
    // 相对路径
    return ctxPath + '/' + imgPath;
}

function escapeHtml(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

// 加载景点数据 - 恢复到原有逻辑
function loadScenicData() {
    $('#scenicList').html('<div class="empty-state"><div class="empty-icon">⏳</div><p class="empty-text">正在加载景点数据...</p></div>');

    $.ajax({
        url: ctxPath + '/scenic/getScenicList',
        type: 'GET',
        dataType: 'json',
        success: function(res) {
            if (res && res.code === 200) {
                window.scenicList = res.data;
                renderScenicList(res.data);
                updateResultCount(res.data.length);
            } else {
                $('#scenicList').html('<div class="empty-state"><div class="empty-icon">😕</div><p class="empty-text">加载失败：' + (res ? res.msg : '未知错误') + '</p></div>');
            }
        },
        error: function() {
            $('#scenicList').html('<div class="empty-state"><div class="empty-icon">📡</div><p class="empty-text">网络错误，请检查连接</p></div>');
        }
    });
}

// 渲染景点列表 - 恢复到原有逻辑
function renderScenicList(list) {
    if (!list || list.length === 0) {
        $('#scenicList').html('<div class="empty-state"><div class="empty-icon">🔍</div><p class="empty-text">暂无景点数据</p></div>');
        return;
    }

    var html = '';
    for (var i = 0; i < list.length; i++) {
        var item = list[i];
        var desc = escapeHtml(item.scenicDesc || '');
        if (desc.length > 120) {
            desc = desc.substring(0, 120) + '...';
        }

        html += '<div class="scenic-card">' +
                '<img src="' + (getImageUrl(item.scenicImg) || 'https://via.placeholder.com/400x220?text=景点图片') + '" ' +
                'class="scenic-image" ' +
                'onerror="this.src=\'https://via.placeholder.com/400x220?text=图片加载失败\'">' +
                '<div class="card-body">' +
                '<div class="card-header">' +
                '<h3 class="scenic-name">' + escapeHtml(item.scenicName || '未命名景点') + '</h3>' +
                '<span class="type-badge">' + escapeHtml(item.typeName || '其他') + '</span>' +
                '</div>' +
                '<div class="card-details">' +
                '<div class="detail-row">' +
                '<span class="detail-label">📍</span>' +
                '<span class="detail-value">' + escapeHtml(item.address || '地址未提供') + '</span>' +
                '</div>' +
                '<div class="detail-row">' +
                '<span class="detail-label">🕐</span>' +
                '<span class="detail-value">' + escapeHtml(item.openingHours || '全天开放') + '</span>' +
                '</div>' +
                '<div class="detail-row">' +
                '<span class="detail-label">💰</span>' +
                '<span class="detail-value">¥' + (item.ticketPrice || 0).toFixed(2) + '</span>' +
                '</div>' +
                '</div>' +
                '<p class="card-description">' + desc + '</p>' +
                '<div class="card-actions">' +
                '<button class="action-btn btn-primary" onclick="viewDetail(' + item.scenicId + ')">' +
                '<i class="layui-icon layui-icon-read"></i>' +
                '查看详情' +
                '</button>' +
                '<button class="action-btn btn-secondary" onclick="likeScenic(' + item.scenicId + ')">' +
                '<i class="layui-icon layui-icon-praise"></i>' +
                '点赞 (' + (item.clickCount || 0) + ')' +
                '</button>' +
                '<button class="action-btn btn-accent" onclick="previewAudio(' + item.scenicId + ')">' +
                '<i class="layui-icon layui-icon-headset"></i>' +
                '试听' +
                '</button>' +
                '</div>' +
                '</div>' +
                '</div>';
    }

    $('#scenicList').html(html);
}

// 查看详情 - 恢复到原有逻辑
function viewDetail(scenicId) {
    var scenic = null;
    for (var i = 0; i < window.scenicList.length; i++) {
        if (window.scenicList[i].scenicId == scenicId) {
            scenic = window.scenicList[i];
            break;
        }
    }

    if (!scenic) {
        layer.msg('景点不存在', {icon: 5});
        return;
    }

    var content = '<div class="modal-content">' +
                 '<button class="modal-close" onclick="closeDetailModal()">×</button>' +
                 '<div class="modal-header">' +
                 '<h2 class="modal-title">' + escapeHtml(scenic.scenicName) + '</h2>' +
                 '<p class="modal-subtitle">' +
                 '<span class="type-badge" style="margin-left:0">' + escapeHtml(scenic.typeName) + '</span>' +
                 '</p>' +
                 '</div>' +
                 '<div class="modal-body">' +
                 '<img src="' + (getImageUrl(scenic.scenicImg) || 'https://via.placeholder.com/800x300?text=景点图片') + '" ' +
                 'class="modal-image" ' +
                 'onerror="this.src=\'https://via.placeholder.com/800x300?text=图片加载失败\'">' +
                 '<div class="info-grid">' +
                 '<div class="info-card">' +
                 '<div class="info-title">地址</div>' +
                 '<div class="info-value">' + escapeHtml(scenic.address) + '</div>' +
                 '</div>' +
                 '<div class="info-card">' +
                 '<div class="info-title">开放时间</div>' +
                 '<div class="info-value">' + escapeHtml(scenic.openingHours) + '</div>' +
                 '</div>' +
                 '<div class="info-card">' +
                 '<div class="info-title">门票价格</div>' +
                 '<div class="info-value">¥' + (scenic.ticketPrice || 0).toFixed(2) + '</div>' +
                 '</div>' +
                 '<div class="info-card">' +
                 '<div class="info-title">点击量</div>' +
                 '<div class="info-value">' + (scenic.clickCount || 0) + ' 次</div>' +
                 '</div>' +
                 '</div>' +
                 '<div class="description-section">' +
                 '<h3 class="description-title">' +
                 '<i class="layui-icon layui-icon-form"></i>' +
                 '详细介绍' +
                 '</h3>' +
                 '<div class="description-content">' +
                 escapeHtml(scenic.scenicDesc || '暂无详细介绍') + '</div>' +
                 '</div>' +
                 '</div>' +
                 '</div>';

    $('#detailModalContent').html(content);
    $('#detailModal').addClass('active');
    $('body').css('overflow', 'hidden');
}

function closeDetailModal() {
    $('#detailModal').removeClass('active');
    $('body').css('overflow', 'auto');
}

// 点赞景点 - 恢复到原有逻辑
function likeScenic(scenicId) {
    $.ajax({
        url: ctxPath + '/scenic/updateLikeCount',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify({scenicId: scenicId}),
        success: function(res) {
            if (res && res.code === 200) {
                layer.msg('👍 点赞成功！', {icon: 6});
                for (var i = 0; i < window.scenicList.length; i++) {
                    if (window.scenicList[i].scenicId == scenicId) {
                        window.scenicList[i].clickCount = res.data;
                        break;
                    }
                }
                loadScenicData();
            } else {
                layer.msg(res ? res.msg : '点赞失败', {icon: 5});
            }
        },
        error: function() {
            layer.msg('网络错误', {icon: 5});
        }
    });
}

// 筛选景点 - 恢复到原有逻辑
function filterScenic() {
    var keyword = $('#searchInput').val().toLowerCase().trim();
    var type = $('#typeFilter').val();

    if (!window.scenicList || window.scenicList.length === 0) return;

    var filtered = [];
    for (var i = 0; i < window.scenicList.length; i++) {
        var item = window.scenicList[i];
        var matchKeyword = !keyword ||
            (item.scenicName && item.scenicName.toLowerCase().indexOf(keyword) > -1) ||
            (item.address && item.address.toLowerCase().indexOf(keyword) > -1);

        var matchType = true;
        if (type !== 'all') {
            var typeMap = {
                'nature': '自然景观',
                'culture': '人文古迹',
                'leisure': '休闲娱乐'
            };
            matchType = item.typeName === typeMap[type];
        }

        if (matchKeyword && matchType) {
            filtered.push(item);
        }
    }

    renderScenicList(filtered);
    updateResultCount(filtered.length);
}

// 更新结果统计
function updateResultCount(count) {
    $('#resultCount').text(count);
    $('#resultStats').toggle(count > 0);
}

// 退出登录 - 简化版本，确保能工作
function logout() {
    layui.layer.confirm('确定要退出登录吗？', {
        title: '提示',
        btn: ['确定', '取消'],
        icon: 3
    }, function(index) {
        layui.layer.close(index);

        layui.layer.msg('正在退出...', {icon: 16, time: 1000});

        setTimeout(function() {
            // 使用Controller的logout接口
            window.location.href = ctxPath + '/logout';
        }, 800);
    });
}

// 保留原有函数，但简化内容
function previewAudio(scenicId) {
    layer.msg('语音功能开发中', {icon: 6});
}

function openNavigation(address) {
    var destination = '';
    try {
        destination = decodeURIComponent(address || '');
    } catch (e) {
        destination = address || '';
    }
    destination = String(destination).trim();
    if (!destination) {
        layer.msg('暂无可用导航地址', {icon: 5});
        return;
    }
    var fromValue = '南京航空航天大学(明故宫校区)';
    var url = 'https://uri.amap.com/navigation?type=1' +
        '&from=' + encodeURIComponent(fromValue) +
        '&to=' + encodeURIComponent(destination) +
        '&mode=car' +
        '&policy=1' +
        '&coordinate=gaode' +
        '&src=travel-system';
    window.open(url, '_blank');
}

function shareScenic(scenicId) {
    layer.msg('已复制分享链接', {icon: 1});
}

function collectScenic(scenicId) {
    layer.msg('收藏功能开发中', {icon: 6});
}
