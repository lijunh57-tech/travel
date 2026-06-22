(function () {
    var ctxPath = '';
    var scenicList = [];
    var layer = null;
    var layerReady = false;

    // 确保 layer 加载完成的函数
    function ensureLayer(callback) {
        if (layer && layerReady) {
            callback();
            return;
        }
        
        layui.use('layer', function () {
            layer = layui.layer;
            layerReady = true;
            callback();
        });
    }

    $(function () {
        ctxPath = window.ctxPath || '';
        layui.use('layer', function () {
            layer = layui.layer;
            layerReady = true;
            loadScenicData();
            loadRouteData();

            $('#searchInput').on('keyup', function (e) {
                if (e.keyCode === 13) {
                    filterScenic();
                }
            });

            $('#typeFilter').on('change', filterScenic);
        });
    });

    function escapeHtml(text) {
        if (text === null || text === undefined) return '';
        return String(text)
            .replace(/&/g, '&amp;')
            .replace(/</g, '&lt;')
            .replace(/>/g, '&gt;')
            .replace(/"/g, '&quot;')
            .replace(/'/g, '&#039;');
    }

    function getImageUrl(imgPath) {
        if (!imgPath) {
            return ctxPath + '/images/scenic/default.jpg';
        }
        if (imgPath.indexOf('http://') === 0 || imgPath.indexOf('https://') === 0 || imgPath.indexOf('//') === 0) {
            return imgPath;
        }
        if (imgPath.indexOf('/') === 0) {
            return ctxPath + imgPath;
        }
        return ctxPath + '/' + imgPath;
    }

    function getAudioUrl(audioPath) {
        if (!audioPath) {
            return '';
        }
        if (audioPath.indexOf('http://') === 0 || audioPath.indexOf('https://') === 0) {
            return audioPath;
        }
        if (audioPath.indexOf('/') === 0) {
            return ctxPath + audioPath;
        }
        return ctxPath + '/' + audioPath;
    }

    function recenterLayer(index) {
        if (!layer || index === undefined || index === null) {
            return;
        }
        var $layerEl = $('#layui-layer' + index);
        if ($layerEl.length === 0) {
            return;
        }
        var layerHeight = $layerEl.outerHeight() || 0;
        var top = Math.max((window.innerHeight - layerHeight) / 2, 20);
        layer.style(index, { top: top + 'px' });
    }

    function loadScenicData() {
        $.ajax({
            url: ctxPath + '/scenic/getScenicList',
            type: 'GET',
            dataType: 'json',
            success: function (res) {
                if (res && res.code === 200) {
                    scenicList = res.data || [];
                    renderScenicList(scenicList);
                } else {
                    $('#scenicList').html('<div class="empty-state"><div class="empty-icon">!</div><p class="empty-text">加载失败</p></div>');
                }
            },
            error: function () {
                $('#scenicList').html('<div class="empty-state"><div class="empty-icon">!</div><p class="empty-text">网络异常</p></div>');
            }
        });
    }

    function renderScenicList(list) {
        if (!list || list.length === 0) {
            $('#scenicList').html('<div class="empty-state"><div class="empty-icon">-</div><p class="empty-text">暂无景点数据</p></div>');
            return;
        }

        var html = '';
        list.forEach(function (item) {
            var desc = escapeHtml(item.scenicDesc || '');
            if (desc.length > 120) {
                desc = desc.substring(0, 120) + '...';
            }
            var routeDesc = escapeHtml(item.recommendRouteDesc || '');
            if (routeDesc.length > 90) {
                routeDesc = routeDesc.substring(0, 90) + '...';
            }

            var ticketPrice = Number(item.ticketPrice || 0);
            var priceText = isNaN(ticketPrice) ? '0.00' : ticketPrice.toFixed(2);

            html += '' +
                '<div class="scenic-card">' +
                    '<img src="' + getImageUrl(item.scenicImg) + '" class="scenic-image" onerror="this.src=\'' + ctxPath + '/images/scenic/default.jpg\'">' +
                    '<div class="card-body">' +
                        '<div class="card-header">' +
                            '<h3 class="scenic-name">' + escapeHtml(item.scenicName || '未命名景点') + '</h3>' +
                            '<span class="type-badge">' + escapeHtml(item.typeName || '其他') + '</span>' +
                        '</div>' +
                        '<div class="card-details">' +
                            '<div class="detail-row"><span class="detail-value">地址: ' + escapeHtml(item.address || '') + '</span></div>' +
                            '<div class="detail-row"><span class="detail-value">开放: ' + escapeHtml(item.openingHours || '全天开放') + '</span></div>' +
                            '<div class="detail-row"><span class="detail-value">票价: ¥' + priceText + '</span></div>' +
                        '</div>' +
                        '<p class="card-description">' + desc + '</p>' +/*
                        (routeDesc ? '<div class="detail-row"><span class="detail-value">推荐路线: ' + routeDesc + '</span></div>' : '') + */
                        '<div class="card-actions">' +
                            '<button class="action-btn btn-primary" onclick="viewDetail(' + item.scenicId + ')">查看详情</button>' +
                            '<button class="action-btn btn-secondary" onclick="likeScenic(' + item.scenicId + ')">点赞(' + (item.clickCount || 0) + ')</button>' +
                            '<button class="action-btn btn-accent" onclick="previewAudio(' + item.scenicId + ')">试听</button>' +
                        '</div>' +
                    '</div>' +
                '</div>';
        });

        $('#scenicList').html(html);
    }

    // 检查景点是否已收藏
    function isCollected(scenicId) {
        var collections = [];
        try {
            collections = JSON.parse(localStorage.getItem('scenic_collections') || '[]');
        } catch (e) {
            collections = [];
        }
        return collections.some(function (c) { return String(c.scenicId) === String(scenicId); });
    }

    // 更新收藏按钮状态
    function updateCollectButton(layero, scenicId) {
        var btn = layero.find('button[onclick*="collectScenic"]');
        if (isCollected(scenicId)) {
            btn.text('已收藏').addClass('collected').attr('onclick', 'uncollectScenic(' + scenicId + ')');
        } else {
            btn.text('收藏').removeClass('collected').attr('onclick', 'collectScenic(' + scenicId + ')');
        }
    }

    window.viewDetail = function (scenicId) {
        if (!layer) {
            layui.use('layer', function () {
                layer = layui.layer;
                window.viewDetail(scenicId);
            });
            return;
        }

        var scenic = scenicList.find(function (item) { return String(item.scenicId) === String(scenicId); });
        if (!scenic) {
            layer.msg('景点不存在', { icon: 5 });
            return;
        }

        var ticketPrice = Number(scenic.ticketPrice || 0);
        var priceText = isNaN(ticketPrice) ? '0.00' : ticketPrice.toFixed(2);
        var audioUrl = getAudioUrl(scenic.audioUrl);
        var routeStart = escapeHtml(scenic.recommendStartPoint || '');
        var routeEnd = escapeHtml(scenic.recommendEndPoint || '');
        
        // 检查是否已收藏
        var isAlreadyCollected = isCollected(scenicId);
        var collectBtnText = isAlreadyCollected ? '已收藏' : '收藏';
        var collectBtnClass = isAlreadyCollected ? 'btn-collected' : 'btn-accent';

        var content = '' +
            '<div class="modal-content" style="padding:18px;">' +
                '<h2 class="modal-title">' + escapeHtml(scenic.scenicName || '') + '</h2>' +
                '<img src="' + getImageUrl(scenic.scenicImg) + '" class="modal-image" style="width:100%;margin:10px 0;" onerror="this.src=\'' + ctxPath + '/images/scenic/default.jpg\'">' +
                '<div class="info-grid">' +
                    '<div class="info-card"><div class="info-title">地址</div><div class="info-value">' + escapeHtml(scenic.address || '') + '</div></div>' +
                    '<div class="info-card"><div class="info-title">开放时间</div><div class="info-value">' + escapeHtml(scenic.openingHours || '全天开放') + '</div></div>' +
                    '<div class="info-card"><div class="info-title">票价</div><div class="info-value">¥' + priceText + '</div></div>' +
                    '<div class="info-card"><div class="info-title">点击量</div><div class="info-value">' + (scenic.clickCount || 0) + '</div></div>' +
                '</div>' +
                '<div class="description-section" style="margin-top:10px;">' +
                    '<h3 class="description-title">详细介绍</h3>' +
                    '<div class="description-content">' + escapeHtml(scenic.scenicDesc || '暂无介绍') + '</div>' +
                '</div>' +
                /*
                ((routeStart && routeEnd)
                    ? '<div class="description-section" style="margin-top:10px;">' +
                        '<h3 class="description-title">推荐导航路线</h3>' +
                        '<div class="description-content">起点：' + routeStart + '<br>终点：' + routeEnd + '</div>' +
                      '</div>'
                    : '') +
                    */
                (audioUrl ? '<div class="audio-section" style="margin-top:10px;"><audio controls style="width:100%"><source src="' + audioUrl + '" type="audio/mpeg"></audio></div>' : '') +
                '<div class="comment-section" id="commentSection_' + scenicId + '" style="margin-top:15px;padding:15px;background:#f9f9f9;border-radius:8px;">' +
                    '<h4 style="margin:0 0 10px 0;color:#333;">游客评论</h4>' +
                    '<div id="commentStats_' + scenicId + '" style="margin-bottom:10px;color:#666;font-size:13px;"></div>' +
                    '<div id="commentList_' + scenicId + '" style="max-height:200px;overflow-y:auto;margin-bottom:10px;"></div>' +
                    '<div class="comment-form" style="margin-top:10px;">' +
                        '<div style="display:flex;align-items:center;gap:10px;margin-bottom:8px;">' +
                            '<span style="color:#666;font-size:13px;">评分：</span>' +
                            '<div class="rating-stars" id="ratingStars_' + scenicId + '" style="display:flex;gap:2px;">' +
                                '<span class="star" data-value="1" style="cursor:pointer;font-size:20px;color:#ddd;">★</span>' +
                                '<span class="star" data-value="2" style="cursor:pointer;font-size:20px;color:#ddd;">★</span>' +
                                '<span class="star" data-value="3" style="cursor:pointer;font-size:20px;color:#ddd;">★</span>' +
                                '<span class="star" data-value="4" style="cursor:pointer;font-size:20px;color:#ddd;">★</span>' +
                                '<span class="star" data-value="5" style="cursor:pointer;font-size:20px;color:#ddd;">★</span>' +
                            '</div>' +
                            '<span id="ratingText_' + scenicId + '" style="color:#ff9800;font-size:13px;"></span>' +
                        '</div>' +
                        '<textarea id="commentContent_' + scenicId + '" placeholder="分享您的旅游体验..." style="width:100%;height:60px;padding:8px;border:1px solid #ddd;border-radius:4px;resize:none;font-size:13px;"></textarea>' +
                        '<button onclick="submitComment(' + scenicId + ')" style="margin-top:8px;padding:6px 20px;background:#4CAF50;color:#fff;border:none;border-radius:4px;cursor:pointer;font-size:13px;">发表评论</button>' +
                    '</div>' +
                '</div>' +
                '<div class="modal-actions" style="display:flex;gap:8px;margin-top:12px;">' +
                    '<button class="action-btn btn-primary" onclick="openNavigation(' + scenicId + ')" style="flex:1;">导航</button>' +
                    '<button class="action-btn btn-secondary" onclick="shareScenic(' + scenicId + ')" style="flex:1;">分享</button>' +
                    '<button class="action-btn ' + collectBtnClass + '" id="collectBtn_' + scenicId + '" onclick="collectScenic(' + scenicId + ')" style="flex:1;">' + collectBtnText + '</button>' +
                '</div>' +
            '</div>';

        var resizeNamespace = '';
        layer.open({
            type: 1,
            title: false,
            area: ['850px', 'auto'],
            offset: 'auto',
            maxWidth: 900,
            content: content,
            shadeClose: true,
            scrollbar: true,
            success: function (layero, index) {
                resizeNamespace = '.layerCenter' + index;
                recenterLayer(index);
                setTimeout(function () {
                    recenterLayer(index);
                }, 50);
                layero.find('img').on('load', function () {
                    recenterLayer(index);
                });
                $(window).off('resize' + resizeNamespace).on('resize' + resizeNamespace, function () {
                    recenterLayer(index);
                });
                // 更新收藏按钮状态
                updateCollectButton(layero, scenicId);
            },
            end: function () {
                if (resizeNamespace) {
                    $(window).off('resize' + resizeNamespace);
                }
            }
        });
    };

    window.likeScenic = function (scenicId) {
        $.ajax({
            url: ctxPath + '/scenic/updateLikeCount',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify({ scenicId: scenicId }),
            success: function (res) {
                if (res && res.code === 200) {
                    layer && layer.msg('点赞成功', { icon: 6 });
                    loadScenicData();
                } else {
                    layer && layer.msg((res && res.msg) ? res.msg : '点赞失败', { icon: 5 });
                }
            },
            error: function () {
                layer && layer.msg('网络异常', { icon: 5 });
            }
        });
    };

    window.previewAudio = function (scenicId) {
        layui.use('layer', function (ly) {
            var scenic = scenicList.find(function (item) { return String(item.scenicId) === String(scenicId); });
            if (!scenic) {
                ly.msg('景点不存在', { icon: 2 });
                return;
            }

            var audioUrl = getAudioUrl(scenic.audioUrl);
            if (!audioUrl) {
                ly.msg('暂无音频', { icon: 0 });
                return;
            }

            var content = '<div style="padding:20px;text-align:center;">' +
                '<audio id="previewAudio" controls style="width:100%;" src="' + audioUrl + '"></audio>' +
                '<p id="previewHint" style="margin-top:12px;color:#666;">试听30秒，详情页可听完整版本</p>' +
                '</div>';

            ly.open({
                type: 1,
                title: '语音讲解试听',
                area: ['420px', '260px'],
                offset: 'auto',
                content: content,
                shadeClose: true,
                success: function (layero, index) {
                    recenterLayer(index);
                    setTimeout(function () {
                        recenterLayer(index);
                    }, 30);
                    var audio = document.getElementById('previewAudio');
                    if (!audio) return;
                    var onTimeUpdate = function () {
                        if (audio.currentTime >= 30) {
                            audio.pause();
                            audio.currentTime = 0;
                            var hint = document.getElementById('previewHint');
                            if (hint) hint.innerText = '试听结束（30秒）';
                            audio.removeEventListener('timeupdate', onTimeUpdate);
                        }
                    };
                    audio.addEventListener('timeupdate', onTimeUpdate);
                    layero.find('audio').on('loadedmetadata canplay', function () {
                        recenterLayer(index);
                    });
                },
                end: function () {
                    var audio = document.getElementById('previewAudio');
                    if (audio) {
                        audio.pause();
                        audio.src = '';
                    }
                }
            });
        });
    };

    // 导航相关变量
    var navMap = null;
    var navStartPoint = null;
    var navEndPoint = null;
    var navStartName = '';
    var navEndName = '';
    var navDrivingRoute = null;

    // 获取用户当前位置
    function getUserLocation() {
        return new Promise(function (resolve, reject) {
            if (!navigator.geolocation) {
                reject(new Error('浏览器不支持定位功能'));
                return;
            }
            navigator.geolocation.getCurrentPosition(
                function (position) {
                    resolve({
                        lng: position.coords.longitude,
                        lat: position.coords.latitude
                    });
                },
                function (error) {
                    var msg = '定位失败';
                    if (error.code === 1) msg = '用户拒绝定位权限';
                    else if (error.code === 2) msg = '无法获取位置';
                    else if (error.code === 3) msg = '定位超时';
                    reject(new Error(msg));
                },
                { enableHighAccuracy: true, timeout: 15000, maximumAge: 60000 }
            );
        });
    }

    // 地理编码函数 - 使用高德Web服务API
    function geocodeAddress(address) {
        return new Promise(function (resolve, reject) {
            // 使用JSONP方式调用高德地理编码API
            var script = document.createElement('script');
            script.type = 'text/javascript';
            // 需要在高德开放平台申请真正的key，这里使用一个示例key
            var amapKey = 'your_amap_web_key'; // 需要替换为有效的高德Web服务Key
            var apiUrl = 'https://restapi.amap.com/v3/geo?key=' + amapKey + '&address=' + encodeURIComponent(address) + '&city=南京';
            
            var callbackName = 'geocode_callback_' + Date.now();
            window[callbackName] = function(result) {
                delete window[callbackName];
                if (result && result.status === '1' && result.geocodes && result.geocodes.length > 0) {
                    var location = result.geocodes[0].location;
                    var parts = location.split(',');
                    resolve({ lng: parseFloat(parts[0]), lat: parseFloat(parts[1]) });
                } else {
                    reject(new Error('地址解析失败: ' + address));
                }
            };
            
            script.src = apiUrl + '&callback=' + callbackName;
            script.onerror = function() {
                delete window[callbackName];
                reject(new Error('网络请求失败'));
            };
            document.head.appendChild(script);
        });
    }

    // 初始化导航地图
    function initNavMap() {
        var container = document.getElementById('navMapContainer');
        if (!container) return false;
        
        if (navMap) {
            navMap.destroy();
        }
        
        try {
            navMap = new AMap.Map('navMapContainer', {
                zoom: 12,
                center: [118.796877, 32.011265], // 南京默认中心
                viewMode: '2D'
            });
            return true;
        } catch (e) {
            console.error('地图初始化失败:', e);
            return false;
        }
    }

    // 搜索路线
    function searchRoute(startLng, startLat, endLng, endLat) {
        return new Promise(function (resolve, reject) {
            if (!window.AMap) {
                reject(new Error('高德地图未加载'));
                return;
            }
            
            AMap.plugin('AMap.Driving', function () {
                if (navDrivingRoute) {
                    navDrivingRoute.clear();
                }
                
                navDrivingRoute = new AMap.Driving({
                    map: navMap,
                    panel: 'navResult',
                    policy: AMap.DrivingPolicy.LEAST_TIME,
                    autoFitView: true
                });
                
                navDrivingRoute.search(
                    [startLng, startLat],
                    [endLng, endLat],
                    function (status, result) {
                        if (status === 'complete') {
                            // 提取路线信息
                            var routes = result.routes;
                            if (routes && routes.length > 0) {
                                var route = routes[0];
                                var distance = (route.distance / 1000).toFixed(1);
                                var time = Math.ceil(route.time / 60);
                                
                                document.getElementById('navDistance').textContent = '距离: ' + distance + ' 公里';
                                document.getElementById('navTime').textContent = '预计时间: ' + time + ' 分钟';
                            }
                            resolve(result);
                        } else {
                            reject(new Error('路线规划失败'));
                        }
                    }
                );
            });
        });
    }

    // 在高德地图中打开
    window.openInGaode = function () {
        var startCoord = navStartPoint ? navStartPoint.lng + ',' + navStartPoint.lat : '';
        var endCoord = navEndPoint ? navEndPoint.lng + ',' + navEndPoint.lat : '';
        
        var url = 'https://uri.amap.com/navigation?type=1' +
            '&from=' + encodeURIComponent(navStartName) + ',' + startCoord +
            '&to=' + encodeURIComponent(navEndName) + ',' + endCoord +
            '&mode=car' +
            '&policy=1' +
            '&coordinate=gaode' +
            '&src=travel-system';
        window.open(url, '_blank');
    };

    // 关闭导航弹窗
    window.closeNavigation = function () {
        var modal = document.getElementById('navigationModal');
        if (modal) {
            modal.style.display = 'none';
        }
        if (navDrivingRoute) {
            navDrivingRoute.clear();
        }
    };

    // 直接打开高德地图导航
    function openGaodeNav(startName, startLng, startLat, endName, endLng, endLat) {
        var url = 'https://uri.amap.com/navigation?type=1' +
            '&from=' + encodeURIComponent(startName) + ',' + startLng + ',' + startLat +
            '&to=' + encodeURIComponent(endName) + ',' + endLng + ',' + endLat +
            '&mode=car' +
            '&policy=1' +
            '&coordinate=gaode' +
            '&src=travel-system';
        window.open(url, '_blank');
    }

    // 南京主要景点坐标（备用）- 与数据库景点名称匹配
    var nanjingScenicCoords = {
        '中山陵': [118.8597, 32.0603],
        '明孝陵': [118.8742, 32.0580],
        '夫子庙': [118.7870, 32.0174],
        '南京博物院': [118.7794, 32.0567],
        '玄武湖': [118.7969, 32.0586],
        '总统府': [118.7780, 32.0403],
        '南京大屠杀纪念馆': [118.7537, 32.0400],
        '老门东': [118.7810, 32.0140],
        '牛首山': [118.7430, 31.8930],
        '南京动物园': [118.7969, 32.0586],
        '梅花山': [118.8700, 32.0550],
        '梧桐大道': [118.8450, 32.0620],
        '音乐台': [118.8570, 32.0570],
        '鸡鸣寺': [118.8020, 32.0320],
        // 路线起点坐标
        '南京航空航天大学(明故宫校区)': [118.7800, 32.0418],
        '南京航空航天大学': [118.7800, 32.0418],
        '南航金城': [118.7800, 32.0418],
        '中山陵停车场': [118.8600, 32.0580],
        '南京站': [118.7870, 32.0860],
        '南京南站': [118.8038, 31.9750],
        '南京东站': [118.8280, 32.0460],
        '新街口': [118.7900, 32.0480]
    };

    // 模糊匹配函数 - 根据地址获取坐标
    function fuzzyMatchCoords(address) {
        if (!address) return null;
        
        // 1. 精确匹配
        if (nanjingScenicCoords[address]) {
            return nanjingScenicCoords[address];
        }
        
        // 2. 模糊匹配 - 查找包含关系
        for (var key in nanjingScenicCoords) {
            if (address.indexOf(key) !== -1 || key.indexOf(address) !== -1) {
                console.log('模糊匹配成功: ' + address + ' -> ' + key);
                return nanjingScenicCoords[key];
            }
        }
        
        // 3. 尝试提取关键词进行匹配
        var keywords = ['中山陵', '明孝陵', '夫子庙', '玄武湖', '总统府', '牛首山',
                       '南京站', '新街口', '鸡鸣寺', '音乐台', '老门东', '南航'];
        for (var i = 0; i < keywords.length; i++) {
            if (address.indexOf(keywords[i]) !== -1) {
                console.log('关键词匹配成功: ' + address + ' -> ' + keywords[i]);
                return nanjingScenicCoords[keywords[i]];
            }
        }
        
        console.log('模糊匹配失败: ' + address);
        return null;
    }

    window.openNavigation = function (scenicId) {
        var scenic = scenicList.find(function (item) { return String(item.scenicId) === String(scenicId); });
        if (!scenic) {
            layer && layer.msg('景点不存在', { icon: 5 });
            return;
        }
        
        // ========== 诊断日志：对比当前数据与目标URL所需数据 ==========
        console.log('========== 导航诊断日志 ==========');
        console.log('【当前系统数据】');
        console.log('  recommendStartPoint (起点文本): ' + scenic.recommendStartPoint);
        console.log('  recommendEndPoint (终点文本): ' + scenic.recommendEndPoint);
        console.log('  navUrl: ' + scenic.navUrl);
        console.log('  address: ' + scenic.address);
        console.log('  scenicName: ' + scenic.scenicName);
        console.log('【目标URL所需数据（你提供的格式）】');
        console.log('  from[lnglat]: 需要经纬度坐标 (如 118.8219,32.0415)');
        console.log('  from[name]: 需要名称 (已满足)');
        console.log('  from[id]: 需要POI ID (当前缺失)');
        console.log('  to[lnglat]: 需要经纬度坐标');
        console.log('  to[adcode]: 需要行政区划代码 (如 320102)');
        console.log('  to[id]: 需要POI ID (如 B00190AC8N)');
        console.log('  to[poitype]: 需要POI类型代码');
        console.log('  to[modxy]: 需要校准坐标');
        console.log('=====================================');
        // ==============================================================
        
        var routeStart = String(scenic.recommendStartPoint || '').trim();
        var routeEnd = String(scenic.recommendEndPoint || '').trim();
        var fallbackStart = '南京航空航天大学(明故宫校区)';
        var fromValue = routeStart || fallbackStart;
        var destination = routeEnd || String(scenic.navUrl || scenic.address || '').trim();

        if (!destination || destination === '终点') {
            layer && layer.msg('该景点暂无可用导航终点', { icon: 5 });
            return;
        }

        // 使用模糊匹配获取坐标
        var startCoords = fuzzyMatchCoords(fromValue);
        var endCoords = fuzzyMatchCoords(destination);
        
        console.log('【模糊匹配结果】');
        console.log('  导航起点: ' + fromValue + ' -> 坐标: ' + (startCoords ? startCoords.join(',') : '未匹配'));
        console.log('  导航终点: ' + destination + ' -> 坐标: ' + (endCoords ? endCoords.join(',') : '未匹配'));

        // 直接打开高德地图导航（删除导航卡片）
        // 起点使用"南京航空航天大学"（南航金城）的坐标
        var startName = '南京航空航天大学(明故宫校区)';
        var startLng = '118.7800';
        var startLat = '32.0418';
        
        // 终点使用景点名称（从scenic对象获取scenicName）
        var endName = scenic.scenicName || destination;
        
        // 构建高德地图导航URL
        var url;
        if (endCoords) {
            // 如果有终点坐标，使用带坐标的URL
            url = 'https://uri.amap.com/navigation?type=1' +
                '&from=' + encodeURIComponent(startName) + ',' + startLng + ',' + startLat +
                '&to=' + encodeURIComponent(endName) + ',' + endCoords[0] + ',' + endCoords[1] +
                '&mode=car' +
                '&policy=1' +
                '&coordinate=gaode' +
                '&src=travel-system';
        } else {
            // 模糊匹配失败，使用景点名称（高德会自动模糊匹配）
            url = 'https://uri.amap.com/navigation?type=1' +
                '&from=' + encodeURIComponent(startName) + ',' + startLng + ',' + startLat +
                '&to=' + encodeURIComponent(endName) +
                '&mode=car' +
                '&policy=1' +
                '&coordinate=gaode' +
                '&src=travel-system';
        }
        
        console.log('使用新版 ditu.amap.com/dir API 导航');
        console.log('起点: ' + startName + ' (' + startLng + ',' + startLat + ')');
        console.log('终点: ' + endName + ' (' + (endCoords ? endCoords.join(',') : '未匹配') + ')');
        
        // 直接使用新版 ditu.amap.com/dir API
        var newApiUrl = buildNewApiUrl(startName, startLng, startLat, endName, endCoords);
        console.log('导航URL: ' + newApiUrl);
        
        window.open(newApiUrl, '_blank');
        return;
    };

    // 构建新版ditu.amap.com/dir API URL
    function buildNewApiUrl(startName, startLng, startLat, endName, endCoords) {
        var baseUrl = 'https://ditu.amap.com/dir';
        
        // 起点参数
        var fromLnglat = startLng + ',' + startLat;
        var fromName = encodeURIComponent(startName);
        var fromId = 'start-point-' + Date.now();
        
        // 终点参数
        var toLnglat = endCoords ? endCoords[0] + ',' + endCoords[1] : '';
        var toName = encodeURIComponent(endName);
        var toId = 'end-point-' + Date.now();
        var toAdcode = '320100'; // 南京市默认adcode
        var toPoiType = '9900'; // 默认POI类型
        var toModxy = endCoords ? endCoords[0] + ',' + endCoords[1] : '';
        
        var url = baseUrl +
            '?type=car' +
            '&from[lnglat]=' + fromLnglat +
            '&from[name]=' + fromName +
            '&from[id]=' + fromId +
            '&from[adcode]=320100' +
            '&to[adcode]=' + toAdcode +
            '&to[name]=' + toName +
            '&to[id]=' + toId +
            '&to[poitype]=' + toPoiType +
            '&to[lnglat]=' + toLnglat +
            '&to[modxy]=' + toModxy +
            '&src=travel-system' +
            '&innersrc=uriapi' +
            '&policy=1';
        
        return url;
    }

    window.shareScenic = function (scenicId) {
        var scenic = scenicList.find(function (item) { return String(item.scenicId) === String(scenicId); });
        if (!scenic) return;

        var shareUrl = window.location.href.split('?')[0] + '?scenicId=' + scenicId;
        var shareText = '推荐景点: ' + (scenic.scenicName || '') + ' | ' + (scenic.address || '');

        if (navigator.share) {
            navigator.share({
                title: scenic.scenicName || '景点',
                text: shareText,
                url: shareUrl
            });
        } else if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(shareText + ' ' + shareUrl)
                .then(function () { layer && layer.msg('已复制分享内容', { icon: 1 }); })
                .catch(function () { layer && layer.msg('复制失败', { icon: 2 }); });
        }
    };

    window.collectScenic = function (scenicId) {
        var scenic = scenicList.find(function (item) { return String(item.scenicId) === String(scenicId); });
        if (!scenic) return;

        var collections = [];
        try {
            collections = JSON.parse(localStorage.getItem('scenic_collections') || '[]');
        } catch (e) {
            collections = [];
        }

        var exists = collections.some(function (c) { return String(c.scenicId) === String(scenicId); });
        if (!exists) {
            collections.push({
                scenicId: scenicId,
                scenicName: scenic.scenicName,
                collectedAt: new Date().toISOString()
            });
            localStorage.setItem('scenic_collections', JSON.stringify(collections));
            layer && layer.msg('收藏成功', { icon: 1 });
            
            // 更新弹窗中的收藏按钮
            var btn = $('#layui-layer .action-btn[id="collectBtn_' + scenicId + '"]');
            if (btn.length === 0) {
                // 尝试其他选择器
                btn = $('.layui-layer .action-btn[id="collectBtn_' + scenicId + '"]');
            }
            if (btn.length === 0) {
                // 尝试更通用的选择器
                btn = $('[id="collectBtn_' + scenicId + '"]');
            }
            if (btn.length > 0) {
                btn.text('已收藏').addClass('btn-collected').removeClass('btn-accent');
                btn.attr('onclick', 'uncollectScenic(' + scenicId + ')');
            }
        } else {
            layer && layer.msg('已收藏过该景点', { icon: 0 });
        }
    };

    // 取消收藏功能
    window.uncollectScenic = function (scenicId) {
        var collections = [];
        try {
            collections = JSON.parse(localStorage.getItem('scenic_collections') || '[]');
        } catch (e) {
            collections = [];
        }

        var index = -1;
        for (var i = 0; i < collections.length; i++) {
            if (String(collections[i].scenicId) === String(scenicId)) {
                index = i;
                break;
            }
        }

        if (index > -1) {
            collections.splice(index, 1);
            localStorage.setItem('scenic_collections', JSON.stringify(collections));
            layer && layer.msg('已取消收藏', { icon: 1 });
            
            // 更新弹窗中的收藏按钮
            var btn = $('#layui-layer .action-btn[id="collectBtn_' + scenicId + '"]');
            if (btn.length === 0) {
                // 尝试其他选择器
                btn = $('.layui-layer .action-btn[id="collectBtn_' + scenicId + '"]');
            }
            if (btn.length === 0) {
                // 尝试更通用的选择器
                btn = $('[id="collectBtn_' + scenicId + '"]');
            }
            if (btn.length > 0) {
                btn.text('收藏').addClass('btn-accent').removeClass('btn-collected');
                btn.attr('onclick', 'collectScenic(' + scenicId + ')');
            }
        }
    };

    window.filterScenic = function () {
        var keyword = ($('#searchInput').val() || '').toLowerCase().trim();
        var type = $('#typeFilter').val();

        var filtered = scenicList.filter(function (item) {
            var matchKeyword = !keyword ||
                ((item.scenicName || '').toLowerCase().indexOf(keyword) > -1) ||
                ((item.address || '').toLowerCase().indexOf(keyword) > -1);

            var matchType = true;
            if (type !== 'all') {
                var typeMap = {
                    nature: '自然景观',
                    culture: '人文古迹',
                    leisure: '休闲娱乐'
                };
                matchType = item.typeName === typeMap[type];
            }

            return matchKeyword && matchType;
        });

        renderScenicList(filtered);
    };

    window.logout = function () {
        window.location.href = ctxPath + '/visitor/logout';
    };

    window.goAdmin = function () {
        window.location.href = ctxPath + '/admin/index';
    };

    // 加载路线推荐数据
    function loadRouteData() {
        $.ajax({
            url: ctxPath + '/route/getAllRoutes',
            type: 'GET',
            dataType: 'json',
            success: function (res) {
                if (res && res.code === 200) {
                    renderRouteList(res.data || []);
                } else {
                    $('#routeList').html('<div class="empty-state"><div class="empty-icon">!</div><p class="empty-text">加载失败</p></div>');
                }
            },
            error: function () {
                $('#routeList').html('<div class="empty-state"><div class="empty-icon">!</div><p class="empty-text">网络异常</p></div>');
            }
        });
    }

    // 渲染路线推荐列表
    function renderRouteList(list) {
        if (!list || list.length === 0) {
            $('#routeList').html('<div class="empty-state"><div class="empty-icon">🛣️</div><p class="empty-text">暂无路线推荐</p></div>');
            return;
        }

        var html = '';
        list.forEach(function (item) {
            var routeName = escapeHtml(item.routeName || '未命名路线');
            var routeDesc = escapeHtml(item.routeDesc || '暂无描述');
            var startPoint = escapeHtml(item.startPoint || '未知起点');
            var endPoint = escapeHtml(item.endPoint || '未知终点');
            var routeDuration = escapeHtml(item.routeDuration || '时长未知');

            // 路线类型标签
            var typeTag = '';
            if (item.routeType === 0) {
                typeTag = '<span class="route-tag hot">热门</span>';
            } else if (item.routeType === 1) {
                typeTag = '<span class="route-tag recommend">推荐</span>';
            } else {
                typeTag = '<span class="route-tag">类型' + item.routeType + '</span>';
            }

            html += '<div class="route-card" onclick="viewRouteDetail(' + item.routeId + ')">';
            html += '    <div class="route-card-header">';
            html += '        <div class="route-icon">🛣️</div>';
            html += '        <div class="route-title-wrap">';
            html += '            <h3 class="route-title">' + routeName + '</h3>';
            html += '            ' + typeTag;
            html += '        </div>';
            html += '    </div>';
            html += '    <div class="route-card-body">';
            html += '        <div class="route-info-item">';
            html += '            <span class="route-info-label">起点</span>';
            html += '            <span class="route-info-value">' + startPoint + '</span>';
            html += '        </div>';
            html += '        <div class="route-arrow">→</div>';
            html += '        <div class="route-info-item">';
            html += '            <span class="route-info-label">终点</span>';
            html += '            <span class="route-info-value">' + endPoint + '</span>';
            html += '        </div>';
            html += '    </div>';
            html += '    <div class="route-card-footer">';
            html += '        <div class="route-duration">⏱️ ' + routeDuration + '</div>';
            html += '    </div>';
            html += '</div>';
        });

        $('#routeList').html(html);
    }

    // 查看路线详情（弹窗显示路线和沿途景点）
    window.viewRouteDetail = function (routeId) {
        console.log('viewRouteDetail called with routeId:', routeId);
        
        // 使用 ensureLayer 确保 layer 已加载
        ensureLayer(function() {
            console.log('layer ready, proceeding...');
            
            // 显示加载中
            var loadIndex = layer.load(2, { shade: [0.3, '#000'] });

            $.ajax({
                url: ctxPath + '/route/getRouteDetail',
                type: 'GET',
                data: { routeId: routeId },
                dataType: 'json',
                success: function (res) {
                    layer.close(loadIndex);
                    console.log('Route detail response:', res);
                    if (res && res.code === 200 && res.data) {
                        showRouteDetailDialog(res.data);
                    } else {
                        layer.msg(res.msg || '获取路线详情失败', { icon: 5 });
                    }
                },
                error: function (xhr, status, error) {
                    layer.close(loadIndex);
                    console.error('Ajax error:', status, error);
                    layer.msg('网络异常', { icon: 5 });
                }
            });
        });
    };

    // 显示路线详情弹窗 - 使用景点卡片模板样式
    function showRouteDetailDialog(route) {
        console.log('showRouteDetailDialog called with route:', route);
        console.log('layer object:', layer);
        console.log('layerReady:', layerReady);
        
        try {
            var routeName = escapeHtml(route.routeName || '未命名路线');
            var routeDesc = escapeHtml(route.routeDesc || '暂无描述');
            var startPoint = escapeHtml(route.startPoint || '未知起点');
            var endPoint = escapeHtml(route.endPoint || '未知终点');
            var routeDuration = route.routeDuration || 0;
            var scenics = route.scenics || [];
            
            console.log('Parsed route data - routeName:', routeName, 'scenics count:', scenics.length);
            
            // 路线类型标签
            var routeTypeText = '推荐路线';
            if (route.routeType === 0) {
                routeTypeText = '热门路线';
            } else if (route.routeType === 1) {
                routeTypeText = '精品路线';
            }

            // 构建沿途景点HTML - 使用卡片样式
            var scenicsHtml = '';
            if (scenics && scenics.length > 0) {
                scenics.forEach(function (scenic, index) {
                    var scenicName = escapeHtml(scenic.scenicName || '未命名景点');
                    var scenicAddr = escapeHtml(scenic.address || '地址未知');
                    var scenicImg = getImageUrl(scenic.scenicImg);
                    var ticketPrice = Number(scenic.ticketPrice || 0);
                    var priceText = isNaN(ticketPrice) ? '¥0.00' : ticketPrice.toFixed(2);

                    scenicsHtml +=
                        '<div class="scenic-card" style="margin-bottom: 12px;">' +
                        '    <img src="' + scenicImg + '" class="scenic-image" onerror="this.src=\'' + ctxPath + '/images/scenic/default.jpg\'">' +
                        '    <div class="card-body">' +
                        '        <div class="card-header">' +
                        '            <h3 class="scenic-name">第' + (index + 1) + '站: ' + scenicName + '</h3>' +
                        '        </div>' +
                        '        <div class="card-details">' +
                        '            <div class="detail-row"><span class="detail-value">地址: ' + scenicAddr + '</span></div>' +
                        '            <div class="detail-row"><span class="detail-value">票价: ¥' + priceText + '</span></div>' +
                        '        </div>' +
                        '    </div>' +
                        '</div>';
                });
            } else {
                scenicsHtml = '<div class="empty-state"><div class="empty-icon">!</div><p class="empty-text">暂无沿途景点信息</p></div>';
            }

            // 使用景点卡片模板样式
            var html = '' +
                '<div class="scenic-card">' +
                '    <div class="card-body" style="width: 100%;">' +
                '        <div class="card-header">' +
                '            <h3 class="scenic-name">' + routeName + '</h3>' +
                '            <span class="type-badge">' + routeTypeText + '</span>' +
                '        </div>' +
                '        <div class="card-details">' +
                '            <div class="detail-row"><span class="detail-value">起点: ' + startPoint + '</span></div>' +
                '            <div class="detail-row"><span class="detail-value">终点: ' + endPoint + '</span></div>' +
                '            <div class="detail-row"><span class="detail-value">预计时长: ' + routeDuration + ' 分钟</span></div>' +
                '        </div>' +
                '        <p class="card-description">' + routeDesc + '</p>' +
                '        <div style="margin-top: 12px; padding: 10px; background: #f8f9fa; border-radius: 8px;">' +
                '            <h4 style="margin: 0 0 10px 0; font-size: 16px; color: #333;">沿途景点 (' + scenics.length + ')</h4>' +
                '            <div>' + scenicsHtml + '</div>' +
                '        </div>' +
                '    </div>' +
                '</div>';

            console.log('HTML content length:', html.length);
            console.log('Attempting to open layer dialog...');
            
            // 确保 layer 存在
            if (!layer) {
                console.error('layer is null or undefined!');
                layui.use('layer', function() {
                    layer = layui.layer;
                    openDialog();
                });
            } else {
                openDialog();
            }
            
            function openDialog() {
                layer.open({
                    type: 1,
                    title: '路线详情',
                    area: ['600px', '70%'],
                    offset: '100px',
                    content: html,
                    btn: ['关闭'],
                    yes: function (index) {
                        layer.close(index);
                    },
                    success: function (layero, index) {
                        console.log('Dialog opened successfully, index:', index);
                        setTimeout(function() {
                            layero.find('.layui-layer-content').css('overflow', 'auto');
                        }, 100);
                    },
                    cancel: function(index) {
                        console.log('Dialog cancelled');
                    }
                });
                console.log('layer.open called');
            }
        } catch (e) {
            console.error('Error in showRouteDetailDialog:', e);
            if (layer) {
                layer.msg('显示详情失败: ' + e.message, { icon: 5 });
            } else {
                alert('显示详情失败: ' + e.message);
            }
        }
    }

    // ==================== 评论功能 ====================
    
    // 存储当前选择的评分
    var currentRating = 0;

    // 加载评论列表
    window.loadComments = function(scenicId) {
        $.ajax({
            url: ctxPath + '/comment/list',
            type: 'GET',
            data: { scenicId: scenicId },
            success: function(res) {
                if (res && res.code === 200) {
                    renderCommentList(scenicId, res.data);
                }
            },
            error: function() {
                console.error('加载评论失败');
            }
        });
        
        // 加载评论统计
        $.ajax({
            url: ctxPath + '/comment/stats',
            type: 'GET',
            data: { scenicId: scenicId },
            success: function(res) {
                if (res && res.code === 200) {
                    var stats = res.data;
                    var avgRating = stats.avgRating ? stats.avgRating.toFixed(1) : '0.0';
                    $('#commentStats_' + scenicId).html(
                        '共 <strong>' + stats.commentCount + '</strong> 条评论，平均评分 <strong>' + avgRating + '</strong> 星'
                    );
                }
            },
            error: function() {
                console.error('加载评论统计失败');
            }
        });
    };

    // 渲染评论列表
    function renderCommentList(scenicId, comments) {
        var container = $('#commentList_' + scenicId);
        if (!comments || comments.length === 0) {
            container.html('<div style="color:#999;text-align:center;padding:20px;">暂无评论，快来发表第一条评论吧！</div>');
            return;
        }
        
        var html = '';
        comments.forEach(function(comment) {
            var stars = '';
            for (var i = 1; i <= 5; i++) {
                stars += '<span style="color:' + (i <= comment.rating ? '#ff9800' : '#ddd') + ';">★</span>';
            }
            var username = comment.realName || comment.username || '匿名用户';
            // 处理 commentTime，可能是 Date 对象或 ISO 字符串
            var time = '';
            if (comment.commentTime) {
                if (typeof comment.commentTime === 'string') {
                    // 处理 ISO 8601 格式字符串
                    time = comment.commentTime.substring(0, 10);
                } else if (comment.commentTime instanceof Date) {
                    // 处理 Date 对象
                    var d = comment.commentTime;
                    time = d.getFullYear() + '-' +
                           String(d.getMonth() + 1).padStart(2, '0') + '-' +
                           String(d.getDate()).padStart(2, '0');
                }
            }
            
            html += '<div style="padding:10px;border-bottom:1px solid #eee;">' +
                '<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:5px;">' +
                    '<span style="font-weight:bold;color:#333;">' + escapeHtml(username) + '</span>' +
                    '<span style="color:#ff9800;">' + stars + '</span>' +
                '</div>' +
                '<div style="color:#666;font-size:13px;margin-bottom:5px;">' + escapeHtml(comment.commentContent || '') + '</div>' +
                '<div style="color:#999;font-size:12px;">' + time + '</div>' +
            '</div>';
        });
        container.html(html);
    }

    // 提交评论
    window.submitComment = function(scenicId) {
        var rating = currentRating;
        var content = $('#commentContent_' + scenicId).val();
        
        if (!rating || rating < 1 || rating > 5) {
            layer && layer.msg('请选择评分', { icon: 0 });
            return;
        }
        
        if (!content || content.trim() === '') {
            layer && layer.msg('请输入评论内容', { icon: 0 });
            return;
        }
        
        $.ajax({
            url: ctxPath + '/comment/add',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify({
                scenicId: scenicId,
                rating: rating,
                commentContent: content
            }),
            success: function(res) {
                if (res && res.code === 200) {
                    layer && layer.msg('评论成功', { icon: 6 });
                    // 清空表单
                    currentRating = 0;
                    updateRatingDisplay(scenicId, 0);
                    $('#commentContent_' + scenicId).val('');
                    // 重新加载评论
                    loadComments(scenicId);
                } else {
                    layer && layer.msg((res && res.msg) ? res.msg : '评论失败', { icon: 5 });
                }
            },
            error: function() {
                layer && layer.msg('网络异常', { icon: 5 });
            }
        });
    };

    // 更新评分显示
    function updateRatingDisplay(scenicId, rating) {
        var stars = $('#ratingStars_' + scenicId).find('.star');
        stars.each(function(i) {
            $(this).css('color', (i < rating ? '#ff9800' : '#ddd'));
        });
        var ratingText = ['', '非常差', '较差', '一般', '较好', '非常好'];
        $('#ratingText_' + scenicId).text(rating > 0 ? ratingText[rating] : '');
    }

    // 绑定评分点击事件（使用事件委托）
    $(document).on('click', '.rating-stars .star', function() {
        var scenicId = $(this).parent().attr('id').replace('ratingStars_', '');
        var value = parseInt($(this).attr('data-value'));
        currentRating = value;
        updateRatingDisplay(scenicId, value);
    });

    // 在viewDetail成功后加载评论
    var originalViewDetail = window.viewDetail;
    window.viewDetail = function(scenicId) {
        // 先调用原来的viewDetail
        if (originalViewDetail) {
            originalViewDetail(scenicId);
        }
        // 延迟加载评论，确保DOM已渲染
        setTimeout(function() {
            loadComments(scenicId);
        }, 500);
    };
})();
