/**
 * 统计分析页面脚本
 * 获取后端数据填充统计数字和表格
 */

(function() {
    'use strict';

    // 页面加载完成后执行
    document.addEventListener('DOMContentLoaded', function() {
        loadStatistics();
    });

    /**
     * 加载统计数据
     */
    function loadStatistics() {
        // 加载统计数字
        loadStatNumbers();
        
        // 加载热门景点排行
        loadHotScenics();
    }

    /**
     * 加载统计数字
     */
    function loadStatNumbers() {
        const ctxPath = window.ctxPath || '';
        
        fetch(ctxPath + '/admin/api/statistics', {
            method: 'GET',
            credentials: 'same-origin'
        })
        .then(function(response) {
            return response.json();
        })
        .then(function(result) {
            // ApiResult使用code=0或200表示成功
            if ((result.code === 0 || result.code === 200) && result.data) {
                const data = result.data;
                
                // 更新统计数字
                document.getElementById('statScenicCount').textContent = data.scenicCount || 0;
                document.getElementById('statVisitorUserCount').textContent = data.visitorUserCount || 0;
                document.getElementById('statTotalClick').textContent = data.totalClick || 0;
                document.getElementById('statActiveRouteCount').textContent = data.activeRouteCount || 0;
            } else {
                console.error('获取统计数据失败:', result.msg || result.message);
                setDefaultValues();
            }
        })
        .catch(function(error) {
            console.error('请求统计数据出错:', error);
            setDefaultValues();
        });
    }

    /**
     * 设置默认值
     */
    function setDefaultValues() {
        document.getElementById('statScenicCount').textContent = '0';
        document.getElementById('statVisitorUserCount').textContent = '0';
        document.getElementById('statTotalClick').textContent = '0';
        document.getElementById('statActiveRouteCount').textContent = '0';
    }

    /**
     * 加载热门景点排行
     */
    function loadHotScenics() {
        const ctxPath = window.ctxPath || '';
        
        fetch(ctxPath + '/admin/api/hotScenics', {
            method: 'GET',
            credentials: 'same-origin'
        })
        .then(function(response) {
            return response.json();
        })
        .then(function(result) {
            // ApiResult使用code=0或200表示成功
            if ((result.code === 0 || result.code === 200) && result.data) {
                renderHotScenicsTable(result.data);
            } else {
                console.error('获取热门景点失败:', result.msg || result.message);
                renderEmptyTable();
            }
        })
        .catch(function(error) {
            console.error('请求热门景点出错:', error);
            renderEmptyTable();
        });
    }

    /**
     * 渲染热门景点表格
     * @param {Array} scenics 景点数据
     */
    function renderHotScenicsTable(scenics) {
        const tbody = document.getElementById('hotScenicTableBody');
        
        if (!scenics || scenics.length === 0) {
            tbody.innerHTML = '<tr><td colspan="4" class="text-center">暂无数据</td></tr>';
            return;
        }

        // 计算总点击量
        let totalClick = 0;
        scenics.forEach(function(scenic) {
            totalClick += scenic.clickCount || 0;
        });

        // 生成表格行
        let html = '';
        scenics.forEach(function(scenic, index) {
            const rank = index + 1;
            const scenicName = scenic.scenicName || '未知景点';
            const clickCount = scenic.clickCount || 0;
            // 计算占比
            const percentage = totalClick > 0 ? ((clickCount / totalClick) * 100).toFixed(1) + '%' : '0%';
            
            html += '<tr>';
            html += '<td>' + rank + '</td>';
            html += '<td>' + escapeHtml(scenicName) + '</td>';
            html += '<td>' + clickCount + '</td>';
            html += '<td>' + percentage + '</td>';
            html += '</tr>';
        });

        tbody.innerHTML = html;
    }

    /**
     * 渲染空表格
     */
    function renderEmptyTable() {
        const tbody = document.getElementById('hotScenicTableBody');
        tbody.innerHTML = '<tr><td colspan="4" class="text-center">暂无数据</td></tr>';
    }

    /**
     * HTML转义，防止XSS
     * @param {string} text 原始文本
     * @returns {string} 转义后的文本
     */
    function escapeHtml(text) {
        if (!text) return '';
        const div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }

})();