(function () {
    'use strict';

    var ctxPath = window.ctxPath || '';

    function qs(selector) {
        return document.querySelector(selector);
    }

    function escapeHtml(value) {
        if (value === null || value === undefined) return '';
        return String(value)
            .replace(/&/g, '&amp;')
            .replace(/</g, '&lt;')
            .replace(/>/g, '&gt;')
            .replace(/"/g, '&quot;')
            .replace(/'/g, '&#39;');
    }

    function buildQuery(params) {
        var query = Object.keys(params || {})
            .filter(function (k) {
                return params[k] !== null && params[k] !== undefined && String(params[k]).trim() !== '';
            })
            .map(function (k) {
                return encodeURIComponent(k) + '=' + encodeURIComponent(params[k]);
            })
            .join('&');
        return query ? ('?' + query) : '';
    }

    function showMsg(msg) {
        window.alert(msg);
    }

    async function apiGet(path, params) {
        var url = ctxPath + path + buildQuery(params);
        var resp = await fetch(url, {
            method: 'GET',
            credentials: 'same-origin'
        });
        return parseApiResponse(resp);
    }

    async function apiPostJson(path, body) {
        var resp = await fetch(ctxPath + path, {
            method: 'POST',
            credentials: 'same-origin',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(body || {})
        });
        return parseApiResponse(resp);
    }

    async function apiPostForm(path, formObj) {
        var body = new URLSearchParams();
        Object.keys(formObj || {}).forEach(function (k) {
            if (formObj[k] !== null && formObj[k] !== undefined) {
                body.append(k, formObj[k]);
            }
        });
        var resp = await fetch(ctxPath + path, {
            method: 'POST',
            credentials: 'same-origin',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
            },
            body: body.toString()
        });
        return parseApiResponse(resp);
    }

    async function parseApiResponse(resp) {
        var text = await resp.text();
        var isLoginHtml = text && text.indexOf('<title>登录 - 旅游景点管理系统</title>') > -1;
        if (isLoginHtml) {
            showMsg('登录已失效，请重新登录');
            window.location.href = ctxPath + '/login';
            throw new Error('Unauthorized');
        }

        var result;
        try {
            result = text ? JSON.parse(text) : {};
        } catch (e) {
            throw new Error('接口返回不是JSON: ' + text);
        }

        if (resp.status === 401 || result.code === 401) {
            showMsg('登录已失效，请重新登录');
            window.location.href = ctxPath + '/login';
            throw new Error('Unauthorized');
        }

        if (!resp.ok) {
            throw new Error(result.msg || ('HTTP ' + resp.status));
        }

        return result;
    }

    function parseIntSafe(v, fallback) {
        var n = parseInt(v, 10);
        return Number.isNaN(n) ? fallback : n;
    }

    function parseFloatSafe(v, fallback) {
        var n = parseFloat(v);
        return Number.isNaN(n) ? fallback : n;
    }

    function pick(obj, keys, fallback) {
        if (!obj) return fallback;
        for (var i = 0; i < keys.length; i++) {
            var k = keys[i];
            if (obj[k] !== null && obj[k] !== undefined && obj[k] !== '') {
                return obj[k];
            }
        }
        return fallback;
    }

    function normalizeTypeItem(raw) {
        if (!raw || typeof raw !== 'object') return null;
        var typeId = parseIntSafe(pick(raw, ['typeId', 'type_id'], ''), NaN);
        var typeName = pick(raw, ['typeName', 'type_name'], '');
        var typeDesc = pick(raw, ['typeDesc', 'type_desc'], '');
        if (Number.isNaN(typeId) || !String(typeName).trim()) {
            return null;
        }
        return {
            typeId: typeId,
            typeName: String(typeName),
            typeDesc: String(typeDesc || '')
        };
    }

    function normalizeTypeList(payload) {
        var src = [];
        if (Array.isArray(payload)) {
            src = payload;
        } else if (payload && Array.isArray(payload.rows)) {
            src = payload.rows;
        } else if (payload && Array.isArray(payload.list)) {
            src = payload.list;
        }
        return src.map(normalizeTypeItem).filter(function (x) { return !!x; });
    }

    function normalizeApiSuccess(res) {
        return res && (res.code === 200 || res.code === 0);
    }

    function currentModule() {
        var body = document.body;
        return body ? body.getAttribute('data-module') : '';
    }

    function initScenicPage() {
        var tableBody = qs('#scenicTableBody');
        if (!tableBody) return;

        var nameInput = qs('#scenicNameInput');
        var typeSelect = qs('#scenicTypeSelect');
        var searchBtn = qs('#scenicSearchBtn');
        var resetBtn = qs('#scenicResetBtn');
        var addBtn = qs('#scenicAddBtn');
        var formModal = qs('#scenicFormModal');
        var formCloseBtn = qs('#scenicFormCloseBtn');
        var formCancelBtn = qs('#scenicFormCancelBtn');
        var formSaveBtn = qs('#scenicFormSaveBtn');
        var formTitle = qs('#scenicFormTitle');
        var formError = qs('#scenicFormError');
        var formScenicId = qs('#formScenicId');
        var formScenicName = qs('#formScenicName');
        var formTypeId = qs('#formTypeId');
        var formAddress = qs('#formAddress');
        var formOpeningHours = qs('#formOpeningHours');
        var formTicketPrice = qs('#formTicketPrice');
        var formScenicImg = qs('#formScenicImg');
        var formAudioUrl = qs('#formAudioUrl');
        var formStatus = qs('#formStatus');
        var formScenicDesc = qs('#formScenicDesc');

        var scenicTypes = [];
        var scenicRowMap = {};

        function normalizeScenicRow(raw) {
            if (!raw || typeof raw !== 'object') return null;
            var scenicId = parseIntSafe(pick(raw, ['scenicId', 'scenic_id'], ''), NaN);
            if (Number.isNaN(scenicId)) return null;
            return {
                scenicId: scenicId,
                scenicName: String(pick(raw, ['scenicName', 'scenic_name'], '') || ''),
                typeId: parseIntSafe(pick(raw, ['typeId', 'type_id'], ''), NaN),
                typeName: String(pick(raw, ['typeName', 'type_name'], '') || ''),
                address: String(pick(raw, ['address'], '') || ''),
                openingHours: String(pick(raw, ['openingHours', 'opening_hours'], '') || ''),
                ticketPrice: String(pick(raw, ['ticketPrice', 'ticket_price'], '0.00') || '0.00'),
                clickCount: parseIntSafe(pick(raw, ['clickCount', 'click_count'], 0), 0),
                scenicDesc: String(pick(raw, ['scenicDesc', 'scenic_desc'], '') || ''),
                scenicImg: String(pick(raw, ['scenicImg', 'scenic_img'], '') || ''),
                audioUrl: String(pick(raw, ['audioUrl', 'audio_url'], '') || ''),
                status: parseIntSafe(pick(raw, ['status'], 1), 1)
            };
        }

        function setFormError(msg) {
            if (!formError) return;
            formError.textContent = msg || '';
            formError.style.display = msg ? 'block' : 'none';
        }

        function setModalOpen(open) {
            if (!formModal) return;
            formModal.style.display = open ? 'flex' : 'none';
        }

        function resetScenicForm() {
            formScenicId.value = '';
            formScenicName.value = '';
            formTypeId.value = '';
            formAddress.value = '';
            formOpeningHours.value = '';
            formTicketPrice.value = '0.00';
            formScenicImg.value = '';
            formAudioUrl.value = '';
            formStatus.value = '1';
            formScenicDesc.value = '';
            setFormError('');
        }

        function openScenicForm(mode, row) {
            resetScenicForm();
            formModal.setAttribute('data-mode', mode);
            formTitle.textContent = mode === 'edit' ? '编辑景点' : '新增景点';
            if (mode === 'edit' && row) {
                formScenicId.value = row.scenicId;
                formScenicName.value = row.scenicName || '';
                formTypeId.value = Number.isNaN(row.typeId) ? '' : String(row.typeId);
                formAddress.value = row.address || '';
                ensureSelectOption(formOpeningHours, row.openingHours || '');
                formOpeningHours.value = row.openingHours || '';
                formTicketPrice.value = row.ticketPrice || '0.00';
                formScenicImg.value = extractFileName(row.scenicImg || '');
                formAudioUrl.value = extractFileName(row.audioUrl || '');
                formStatus.value = String(row.status == null ? 1 : row.status);
                formScenicDesc.value = row.scenicDesc || '';
            }
            setModalOpen(true);
        }

        function closeScenicForm() {
            setModalOpen(false);
        }

        function ensureSelectOption(selectEl, value) {
            if (!selectEl) return;
            var v = String(value == null ? '' : value).trim();
            if (!v) return;
            var exists = Array.prototype.some.call(selectEl.options, function (opt) {
                return opt.value === v;
            });
            if (!exists) {
                var opt = document.createElement('option');
                opt.value = v;
                opt.textContent = v;
                selectEl.appendChild(opt);
            }
        }

        function extractFileName(v) {
            var s = String(v == null ? '' : v).trim();
            if (!s) return '';
            s = s.replace(/\\\\/g, '/');
            if (s.indexOf('/') >= 0) {
                s = s.substring(s.lastIndexOf('/') + 1);
            }
            return s.trim();
        }

        function buildFixedPath(baseDir, fileName) {
            var name = extractFileName(fileName);
            return name ? (baseDir + name) : '';
        }

        function collectScenicFormPayload() {
            var scenicName = formScenicName.value.trim();
            var typeId = parseIntSafe(formTypeId.value, NaN);
            var address = formAddress.value.trim();
            var openingHours = formOpeningHours.value.trim();
            var ticketPriceNum = parseFloatSafe(formTicketPrice.value, NaN);
            var status = parseIntSafe(formStatus.value, NaN);

            if (!scenicName) {
                return { error: '景点名称不能为空' };
            }
            if (Number.isNaN(typeId)) {
                return { error: '请选择景点类型' };
            }
            if (!address) {
                return { error: '地址不能为空' };
            }
            if (!openingHours) {
                return { error: '开放时间不能为空' };
            }
            if (Number.isNaN(ticketPriceNum) || ticketPriceNum < 0) {
                return { error: '门票价格必须是大于等于0的数字' };
            }
            if (status !== 0 && status !== 1) {
                return { error: '状态值无效' };
            }

            return {
                payload: {
                    scenicName: scenicName,
                    typeId: typeId,
                    address: address,
                    openingHours: openingHours,
                    ticketPrice: ticketPriceNum.toFixed(2),
                    scenicDesc: formScenicDesc.value.trim(),
                    scenicImg: buildFixedPath('/images/scenic/', formScenicImg.value),
                    audioUrl: buildFixedPath('/audio/', formAudioUrl.value),
                    status: status
                }
            };
        }

        async function loadTypes() {
            var res = await apiGet('/admin/api/scenic/types');
            if (!normalizeApiSuccess(res)) {
                throw new Error(res.msg || '加载景点类型失败');
            }
            scenicTypes = normalizeTypeList(res.data);
            var options = ['<option value="">全部类型</option>'];
            var formOptions = ['<option value="">请选择类型</option>'];
            scenicTypes.forEach(function (t) {
                options.push('<option value="' + t.typeId + '">' + escapeHtml(t.typeName) + '</option>');
                formOptions.push('<option value="' + t.typeId + '">' + escapeHtml(t.typeName) + '</option>');
            });
            typeSelect.innerHTML = options.join('');
            if (formTypeId) {
                formTypeId.innerHTML = formOptions.join('');
            }
        }

        function typeNameById(typeId, fallbackTypeName) {
            if (fallbackTypeName) return fallbackTypeName;
            var found = scenicTypes.find(function (t) { return Number(t.typeId) === Number(typeId); });
            return found ? found.typeName : '未分类';
        }

        function statusText(status) {
            return Number(status) === 1 ? '上架' : '下架';
        }

        async function loadList() {
            tableBody.innerHTML = '<tr><td colspan="7">加载中...</td></tr>';
            try {
                var res = await apiGet('/admin/api/scenic/list', {
                    scenicName: nameInput.value.trim(),
                    typeId: typeSelect.value,
                    pageNum: 1,
                    pageSize: 200
                });

                if (!normalizeApiSuccess(res)) {
                    throw new Error(res.msg || '加载景点列表失败');
                }

                var rows = res.data && Array.isArray(res.data.rows) ? res.data.rows : [];
                scenicRowMap = {};
                if (!rows.length) {
                    tableBody.innerHTML = '<tr><td colspan="7">暂无数据</td></tr>';
                    return;
                }

                tableBody.innerHTML = rows.map(function (r) {
                    var row = normalizeScenicRow(r);
                    if (!row) return '';
                    scenicRowMap[String(row.scenicId)] = row;
                    var displayType = typeNameById(row.typeId, row.typeName);
                    return '<tr>' +
                        '<td>' + escapeHtml(row.scenicId) + '</td>' +
                        '<td>' + escapeHtml(row.scenicName) + '</td>' +
                        '<td>' + escapeHtml(displayType) + '</td>' +
                        '<td>' + escapeHtml(row.ticketPrice) + '</td>' +
                        '<td>' + escapeHtml(row.clickCount) + '</td>' +
                        '<td>' + escapeHtml(statusText(row.status)) + '</td>' +
                        '<td>' +
                        '<button class="btn btn-light scenic-edit" data-id="' + row.scenicId + '">编辑</button> ' +
                        '<button class="btn btn-light scenic-del" data-id="' + row.scenicId + '" data-name="' + escapeHtml(row.scenicName) + '">删除</button>' +
                        '</td>' +
                        '</tr>';
                }).join('');
            } catch (err) {
                tableBody.innerHTML = '<tr><td colspan="7">加载失败：' + escapeHtml(err.message) + '</td></tr>';
            }
        }

        async function saveScenicForm() {
            var mode = formModal.getAttribute('data-mode') || 'add';
            var result = collectScenicFormPayload();
            if (result.error) {
                setFormError(result.error);
                return;
            }
            setFormError('');
            try {
                var payload = result.payload;
                var res;
                if (mode === 'edit') {
                    payload.scenicId = parseIntSafe(formScenicId.value, 0);
                    res = await apiPostJson('/admin/api/scenic/update', payload);
                } else {
                    res = await apiPostJson('/admin/api/scenic/add', payload);
                }
                if (!normalizeApiSuccess(res)) {
                    setFormError((mode === 'edit' ? '更新失败：' : '新增失败：') + (res.msg || '未知错误'));
                    return;
                }
                closeScenicForm();
                showMsg(mode === 'edit' ? '更新成功' : '新增成功');
                await loadList();
            } catch (err) {
                setFormError((mode === 'edit' ? '更新失败：' : '新增失败：') + err.message);
            }
        }

        async function deleteScenicById(id, name) {
            if (!confirm('确定删除景点【' + name + '】吗？')) return;
            try {
                var res = await apiPostForm('/admin/api/scenic/delete', { scenicId: id });
                if (!normalizeApiSuccess(res)) {
                    showMsg('删除失败：' + (res.msg || '未知错误'));
                    return;
                }
                showMsg('删除成功');
                await loadList();
            } catch (err) {
                showMsg('删除失败：' + err.message);
            }
        }

        searchBtn.addEventListener('click', loadList);
        resetBtn.addEventListener('click', function () {
            nameInput.value = '';
            typeSelect.value = '';
            loadList();
        });
        addBtn.addEventListener('click', function () {
            openScenicForm('add');
        });
        if (formCloseBtn) {
            formCloseBtn.addEventListener('click', closeScenicForm);
        }
        if (formCancelBtn) {
            formCancelBtn.addEventListener('click', closeScenicForm);
        }
        if (formSaveBtn) {
            formSaveBtn.addEventListener('click', saveScenicForm);
        }

        tableBody.addEventListener('click', function (e) {
            var editBtn = e.target.closest('.scenic-edit');
            if (editBtn) {
                var id = parseIntSafe(editBtn.getAttribute('data-id'), 0);
                var row = scenicRowMap[String(id)];
                if (!row) {
                    showMsg('未找到要编辑的数据，请先刷新列表');
                    return;
                }
                openScenicForm('edit', row);
                return;
            }
            var delBtn = e.target.closest('.scenic-del');
            if (delBtn) {
                deleteScenicById(
                    parseIntSafe(delBtn.getAttribute('data-id'), 0),
                    delBtn.getAttribute('data-name') || ''
                );
            }
        });

        loadTypes().then(loadList).catch(function (err) {
            tableBody.innerHTML = '<tr><td colspan="7">初始化失败：' + escapeHtml(err.message) + '</td></tr>';
        });
    }

    function initUserPage() {
        var tableBody = qs('#userTableBody');
        if (!tableBody) return;

        var nameInput = qs('#userNameInput');
        var roleSelect = qs('#userRoleSelect');
        var searchBtn = qs('#userSearchBtn');
        var resetBtn = qs('#userResetBtn');
        var addBtn = qs('#userAddBtn');

        var userFormModal = qs('#userFormModal');
        var userFormTitle = qs('#userFormTitle');
        var userFormCloseBtn = qs('#userFormCloseBtn');
        var userFormCancelBtn = qs('#userFormCancelBtn');
        var userFormSaveBtn = qs('#userFormSaveBtn');
        var userFormError = qs('#userFormError');
        var formUserId = qs('#formUserId');
        var formUsername = qs('#formUsername');
        var formUserRole = qs('#formUserRole');
        var formPassword = qs('#formPassword');
        var formRealName = qs('#formRealName');
        var formPhone = qs('#formPhone');
        var passwordHint = qs('#passwordHint');

        var userPwdModal = qs('#userPwdModal');
        var userPwdCloseBtn = qs('#userPwdCloseBtn');
        var userPwdCancelBtn = qs('#userPwdCancelBtn');
        var userPwdSaveBtn = qs('#userPwdSaveBtn');
        var userPwdError = qs('#userPwdError');
        var pwdUserId = qs('#pwdUserId');
        var pwdNewPassword = qs('#pwdNewPassword');

        var userRowMap = {};

        function roleText(role) {
            return Number(role) === 1 ? '管理员' : '游客';
        }

        function normalizeUserRow(raw) {
            if (!raw || typeof raw !== 'object') return null;
            var userId = parseIntSafe(pick(raw, ['userId', 'user_id'], ''), NaN);
            if (Number.isNaN(userId)) return null;
            return {
                userId: userId,
                username: String(pick(raw, ['username'], '') || ''),
                realName: String(pick(raw, ['realName', 'real_name'], '') || ''),
                phone: String(pick(raw, ['phone'], '') || ''),
                userRole: parseIntSafe(pick(raw, ['userRole', 'user_role'], 0), 0)
            };
        }

        function setUserFormError(msg) {
            userFormError.textContent = msg || '';
            userFormError.style.display = msg ? 'block' : 'none';
        }

        function setPwdError(msg) {
            userPwdError.textContent = msg || '';
            userPwdError.style.display = msg ? 'block' : 'none';
        }

        function openUserForm(mode, row) {
            userFormModal.setAttribute('data-mode', mode);
            setUserFormError('');
            formUserId.value = '';
            formUsername.value = '';
            formUserRole.value = '0';
            formPassword.value = '';
            formRealName.value = '';
            formPhone.value = '';

            if (mode === 'edit' && row) {
                userFormTitle.textContent = '编辑用户';
                formUserId.value = row.userId;
                formUsername.value = row.username;
                formUserRole.value = String(row.userRole);
                formRealName.value = row.realName || '';
                formPhone.value = row.phone || '';
                formPassword.value = '';
                formPassword.disabled = true;
                formPassword.placeholder = '编辑用户不在此处修改密码';
                if (passwordHint) {
                    passwordHint.textContent = '（编辑时通过“重置密码”操作修改）';
                }
            } else {
                userFormTitle.textContent = '新增用户';
                formPassword.disabled = false;
                formPassword.placeholder = '请输入密码';
                if (passwordHint) {
                    passwordHint.textContent = '*（新增必填）';
                }
            }
            userFormModal.style.display = 'flex';
        }

        function closeUserForm() {
            userFormModal.style.display = 'none';
        }

        function openPwdForm(userId) {
            setPwdError('');
            pwdUserId.value = String(userId);
            pwdNewPassword.value = '';
            userPwdModal.style.display = 'flex';
        }

        function closePwdForm() {
            userPwdModal.style.display = 'none';
        }

        function validateUserForm(mode) {
            var username = formUsername.value.trim();
            var password = formPassword.value.trim();
            var realName = formRealName.value.trim();
            var phone = formPhone.value.trim();
            var userRole = parseIntSafe(formUserRole.value, NaN);

            if (!username) return { error: '用户名不能为空' };
            if (username.length > 50) return { error: '用户名长度不能超过50' };
            if (mode === 'add') {
                if (!password) return { error: '密码不能为空' };
                if (password.length > 100) return { error: '密码长度不能超过100' };
            }
            if (realName.length > 50) return { error: '姓名长度不能超过50' };
            if (phone.length > 20) return { error: '手机号长度不能超过20' };
            if (userRole !== 0 && userRole !== 1) return { error: '角色值无效' };

            return {
                payload: {
                    username: username,
                    password: password,
                    realName: realName,
                    phone: phone,
                    userRole: userRole
                }
            };
        }

        async function loadUsers() {
            tableBody.innerHTML = '<tr><td colspan="6">加载中...</td></tr>';
            try {
                var res = await apiGet('/admin/api/user/list', {
                    username: nameInput.value.trim(),
                    userRole: roleSelect.value,
                    pageNum: 1,
                    pageSize: 200
                });
                if (!normalizeApiSuccess(res)) {
                    throw new Error(res.msg || '加载用户失败');
                }
                var rows = res.data && Array.isArray(res.data.rows) ? res.data.rows : [];
                userRowMap = {};
                if (!rows.length) {
                    tableBody.innerHTML = '<tr><td colspan="6">暂无数据</td></tr>';
                    return;
                }

                tableBody.innerHTML = rows.map(function (u) {
                    var row = normalizeUserRow(u);
                    if (!row) return '';
                    userRowMap[String(row.userId)] = row;
                    return '<tr>' +
                        '<td>' + escapeHtml(row.userId) + '</td>' +
                        '<td>' + escapeHtml(row.username) + '</td>' +
                        '<td>' + escapeHtml(row.realName || '') + '</td>' +
                        '<td>' + escapeHtml(row.phone || '') + '</td>' +
                        '<td>' + escapeHtml(roleText(row.userRole)) + '</td>' +
                        '<td>' +
                        '<button class="btn btn-light user-edit" data-id="' + row.userId + '">编辑</button> ' +
                        '<button class="btn btn-light user-reset" data-id="' + row.userId + '">重置密码</button> ' +
                        '<button class="btn btn-light user-del" data-id="' + row.userId + '" data-name="' + escapeHtml(row.username) + '">删除</button>' +
                        '</td>' +
                        '</tr>';
                }).join('');
            } catch (err) {
                tableBody.innerHTML = '<tr><td colspan="6">加载失败：' + escapeHtml(err.message) + '</td></tr>';
            }
        }

        async function saveUserForm() {
            var mode = userFormModal.getAttribute('data-mode') || 'add';
            var checked = validateUserForm(mode);
            if (checked.error) {
                setUserFormError(checked.error);
                return;
            }
            setUserFormError('');

            try {
                var res;
                if (mode === 'add') {
                    res = await apiPostJson('/admin/api/user/add', checked.payload);
                } else {
                    res = await apiPostJson('/admin/api/user/update', {
                        userId: parseIntSafe(formUserId.value, 0),
                        username: checked.payload.username,
                        realName: checked.payload.realName,
                        phone: checked.payload.phone,
                        userRole: checked.payload.userRole
                    });
                }
                if (!normalizeApiSuccess(res)) {
                    setUserFormError((mode === 'add' ? '新增失败：' : '更新失败：') + (res.msg || '未知错误'));
                    return;
                }
                closeUserForm();
                showMsg(mode === 'add' ? '新增成功' : '更新成功');
                await loadUsers();
            } catch (err) {
                setUserFormError((mode === 'add' ? '新增失败：' : '更新失败：') + err.message);
            }
        }

        async function deleteUser(id, username) {
            if (!confirm('确定删除用户【' + username + '】吗？')) return;
            try {
                var res = await apiPostForm('/admin/api/user/delete', { userId: id });
                if (!normalizeApiSuccess(res)) {
                    showMsg('删除失败：' + (res.msg || '未知错误'));
                    return;
                }
                showMsg('删除成功');
                await loadUsers();
            } catch (err) {
                showMsg('删除失败：' + err.message);
            }
        }

        async function savePassword() {
            var userId = parseIntSafe(pwdUserId.value, 0);
            var newPwd = pwdNewPassword.value.trim();
            if (!newPwd) {
                setPwdError('新密码不能为空');
                return;
            }
            if (newPwd.length > 100) {
                setPwdError('密码长度不能超过100');
                return;
            }
            setPwdError('');
            try {
                var res = await apiPostForm('/admin/api/user/resetPassword', {
                    userId: userId,
                    password: newPwd
                });
                if (!normalizeApiSuccess(res)) {
                    setPwdError('重置失败：' + (res.msg || '未知错误'));
                    return;
                }
                closePwdForm();
                showMsg('重置成功');
            } catch (err) {
                setPwdError('重置失败：' + err.message);
            }
        }

        searchBtn.addEventListener('click', loadUsers);
        resetBtn.addEventListener('click', function () {
            nameInput.value = '';
            roleSelect.value = '';
            loadUsers();
        });
        addBtn.addEventListener('click', function () {
            openUserForm('add');
        });

        if (userFormCloseBtn) userFormCloseBtn.addEventListener('click', closeUserForm);
        if (userFormCancelBtn) userFormCancelBtn.addEventListener('click', closeUserForm);
        if (userFormSaveBtn) userFormSaveBtn.addEventListener('click', saveUserForm);

        if (userPwdCloseBtn) userPwdCloseBtn.addEventListener('click', closePwdForm);
        if (userPwdCancelBtn) userPwdCancelBtn.addEventListener('click', closePwdForm);
        if (userPwdSaveBtn) userPwdSaveBtn.addEventListener('click', savePassword);

        tableBody.addEventListener('click', function (e) {
            var editBtn = e.target.closest('.user-edit');
            if (editBtn) {
                var row = userRowMap[String(parseIntSafe(editBtn.getAttribute('data-id'), 0))];
                if (!row) {
                    showMsg('未找到要编辑的数据，请刷新后重试');
                    return;
                }
                openUserForm('edit', row);
                return;
            }

            var delBtn = e.target.closest('.user-del');
            if (delBtn) {
                deleteUser(
                    parseIntSafe(delBtn.getAttribute('data-id'), 0),
                    delBtn.getAttribute('data-name') || ''
                );
                return;
            }

            var resetBtnInner = e.target.closest('.user-reset');
            if (resetBtnInner) {
                openPwdForm(parseIntSafe(resetBtnInner.getAttribute('data-id'), 0));
            }
        });

        loadUsers();
    }
    function initRoutePage() {
        var tableBody = qs('#routeTableBody');
        if (!tableBody) return;

        var routeNameInput = qs('#routeNameInput');
        var routeTypeSelect = qs('#routeTypeSelect');
        var routeStatusSelect = qs('#routeStatusSelect');
        var routeSearchBtn = qs('#routeSearchBtn');
        var routeResetBtn = qs('#routeResetBtn');
        var routeAddBtn = qs('#routeAddBtn');
        var routeExportBtn = qs('#routeExportBtn');

        var routeFormModal = qs('#routeFormModal');
        var routeFormTitle = qs('#routeFormTitle');
        var routeFormCloseBtn = qs('#routeFormCloseBtn');
        var routeFormCancelBtn = qs('#routeFormCancelBtn');
        var routeFormSaveBtn = qs('#routeFormSaveBtn');
        var routeFormError = qs('#routeFormError');

        var routeId = qs('#routeId');
        var routeName = qs('#routeName');
        var routeDesc = qs('#routeDesc');
        var routeStartPoint = qs('#routeStartPoint');
        var routeEndPoint = qs('#routeEndPoint');
        var routeDuration = qs('#routeDuration');
        var routeType = qs('#routeType');
        var routeStatus = qs('#routeStatus');
        var routeFuzzyKeyword = qs('#routeFuzzyKeyword');
        var routeSearchMapBtn = qs('#routeSearchMapBtn');
        var routePreviewNavBtn = qs('#routePreviewNavBtn');

        var rowsCache = [];
        var rowMap = {};

        function typeText(v) {
            return Number(v) === 1 ? '个性推荐' : '通用推荐';
        }

        function statusText(v) {
            return Number(v) === 1 ? '启用' : '停用';
        }

        function setFormError(msg) {
            routeFormError.textContent = msg || '';
            routeFormError.style.display = msg ? 'block' : 'none';
        }

        function normalizeRow(raw) {
            if (!raw || typeof raw !== 'object') return null;
            var id = parseIntSafe(pick(raw, ['routeId', 'route_id'], ''), NaN);
            if (Number.isNaN(id)) return null;
            return {
                routeId: id,
                routeName: String(pick(raw, ['routeName', 'route_name'], '') || ''),
                routeDesc: String(pick(raw, ['routeDesc', 'route_desc'], '') || ''),
                startPoint: String(pick(raw, ['startPoint', 'start_point'], '') || ''),
                endPoint: String(pick(raw, ['endPoint', 'end_point'], '') || ''),
                routeDuration: parseIntSafe(pick(raw, ['routeDuration', 'route_duration'], 0), 0),
                routeType: parseIntSafe(pick(raw, ['routeType', 'route_type'], 0), 0),
                status: parseIntSafe(pick(raw, ['status'], 1), 1)
            };
        }

        function resetForm() {
            routeId.value = '';
            routeName.value = '';
            routeDesc.value = '';
            routeStartPoint.value = '南京航空航天大学(明故宫校区)';
            routeEndPoint.value = '';
            routeDuration.value = '120';
            routeType.value = '0';
            routeStatus.value = '1';
            routeFuzzyKeyword.value = '';
            setFormError('');
        }

        function openForm(mode, row) {
            resetForm();
            routeFormModal.setAttribute('data-mode', mode);
            routeFormTitle.textContent = mode === 'edit' ? '编辑路线' : '新增路线';
            if (mode === 'edit' && row) {
                routeId.value = String(row.routeId);
                routeName.value = row.routeName;
                routeDesc.value = row.routeDesc;
                routeStartPoint.value = row.startPoint || '';
                routeEndPoint.value = row.endPoint || '';
                routeDuration.value = String(row.routeDuration || 0);
                routeType.value = String(row.routeType == null ? 0 : row.routeType);
                routeStatus.value = String(row.status == null ? 1 : row.status);
                routeFuzzyKeyword.value = row.endPoint || row.routeName;
            }
            routeFormModal.style.display = 'flex';
        }

        function closeForm() {
            routeFormModal.style.display = 'none';
        }

        function collectPayload() {
            var payload = {
                routeName: routeName.value.trim(),
                routeDesc: routeDesc.value.trim(),
                startPoint: routeStartPoint.value.trim(),
                endPoint: routeEndPoint.value.trim(),
                routeDuration: parseIntSafe(routeDuration.value, NaN),
                routeType: parseIntSafe(routeType.value, NaN),
                status: parseIntSafe(routeStatus.value, NaN)
            };
            if (!payload.routeName) return { error: '路线名称不能为空' };
            if (!payload.startPoint) return { error: '起点不能为空' };
            if (!payload.endPoint) return { error: '终点不能为空' };
            if (Number.isNaN(payload.routeDuration) || payload.routeDuration <= 0) return { error: '路线时长必须是正整数' };
            if (payload.routeType !== 0 && payload.routeType !== 1) return { error: '路线类型无效' };
            if (payload.status !== 0 && payload.status !== 1) return { error: '状态无效' };
            return { payload: payload };
        }

        async function loadRoutes() {
            tableBody.innerHTML = '<tr><td colspan="8">加载中...</td></tr>';
            try {
                var res = await apiGet('/admin/api/route/list', {
                    routeName: routeNameInput.value.trim(),
                    routeType: routeTypeSelect.value,
                    status: routeStatusSelect.value,
                    pageNum: 1,
                    pageSize: 200
                });
                if (!normalizeApiSuccess(res)) {
                    throw new Error(res.msg || '加载路线失败');
                }
                var rows = res.data && Array.isArray(res.data.rows) ? res.data.rows : [];
                rowsCache = [];
                rowMap = {};
                if (!rows.length) {
                    tableBody.innerHTML = '<tr><td colspan="8">暂无数据</td></tr>';
                    return;
                }
                tableBody.innerHTML = rows.map(function (r) {
                    var row = normalizeRow(r);
                    if (!row) return '';
                    rowsCache.push(row);
                    rowMap[String(row.routeId)] = row;
                    return '<tr>' +
                        '<td>' + escapeHtml(row.routeId) + '</td>' +
                        '<td>' + escapeHtml(row.routeName) + '</td>' +
                        '<td>' + escapeHtml(row.startPoint) + '</td>' +
                        '<td>' + escapeHtml(row.endPoint) + '</td>' +
                        '<td>' + escapeHtml(row.routeDuration) + '</td>' +
                        '<td>' + escapeHtml(typeText(row.routeType)) + '</td>' +
                        '<td>' + escapeHtml(statusText(row.status)) + '</td>' +
                        '<td>' +
                        '<button class="btn btn-light route-edit" data-id="' + row.routeId + '">编辑</button> ' +
                        '<button class="btn btn-light route-del" data-id="' + row.routeId + '" data-name="' + escapeHtml(row.routeName) + '">删除</button>' +
                        '</td>' +
                        '</tr>';
                }).join('');
            } catch (err) {
                tableBody.innerHTML = '<tr><td colspan="8">加载失败：' + escapeHtml(err.message) + '</td></tr>';
            }
        }

        async function saveRoute() {
            var mode = routeFormModal.getAttribute('data-mode') || 'add';
            var checked = collectPayload();
            if (checked.error) {
                setFormError(checked.error);
                return;
            }
            setFormError('');
            try {
                var url = '/admin/api/route/add';
                var payload = checked.payload;
                if (mode === 'edit') {
                    url = '/admin/api/route/update';
                    payload.routeId = parseIntSafe(routeId.value, 0);
                }
                var res = await apiPostJson(url, payload);
                if (!normalizeApiSuccess(res)) {
                    setFormError(res.msg || (mode === 'edit' ? '更新失败' : '新增失败'));
                    return;
                }
                closeForm();
                showMsg(mode === 'edit' ? '更新成功' : '新增成功');
                await loadRoutes();
            } catch (err) {
                setFormError((mode === 'edit' ? '更新失败：' : '新增失败：') + err.message);
            }
        }

        async function deleteRoute(id, name) {
            if (!confirm('确定删除路线【' + name + '】吗？')) return;
            try {
                var res = await apiPostForm('/admin/api/route/delete', { routeId: id });
                if (!normalizeApiSuccess(res)) {
                    showMsg('删除失败：' + (res.msg || '未知错误'));
                    return;
                }
                showMsg('删除成功');
                await loadRoutes();
            } catch (err) {
                showMsg('删除失败：' + err.message);
            }
        }

        function exportCsv() {
            if (!rowsCache.length) {
                showMsg('没有可导出的数据');
                return;
            }
            var header = ['route_id', 'route_name', 'start_point', 'end_point', 'route_duration', 'route_type', 'status'];
            var lines = [header.join(',')];
            rowsCache.forEach(function (r) {
                var row = [r.routeId, r.routeName, r.startPoint, r.endPoint, r.routeDuration, r.routeType, r.status];
                lines.push(row.map(function (v) {
                    var s = String(v == null ? '' : v).replace(/"/g, '""');
                    return '"' + s + '"';
                }).join(','));
            });
            var blob = new Blob(['\ufeff' + lines.join('\n')], { type: 'text/csv;charset=utf-8;' });
            var url = URL.createObjectURL(blob);
            var a = document.createElement('a');
            a.href = url;
            a.download = 'route_recommend_export.csv';
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
            URL.revokeObjectURL(url);
        }

        routeSearchBtn.addEventListener('click', loadRoutes);
        routeResetBtn.addEventListener('click', function () {
            routeNameInput.value = '';
            routeTypeSelect.value = '';
            routeStatusSelect.value = '';
            loadRoutes();
        });
        routeAddBtn.addEventListener('click', function () { openForm('add'); });
        routeExportBtn.addEventListener('click', exportCsv);

        routeFormCloseBtn.addEventListener('click', closeForm);
        routeFormCancelBtn.addEventListener('click', closeForm);
        routeFormSaveBtn.addEventListener('click', saveRoute);

        routeSearchMapBtn.addEventListener('click', function () {
            var keyword = routeFuzzyKeyword.value.trim() || routeEndPoint.value.trim();
            if (!keyword) {
                setFormError('请输入终点模糊匹配关键字');
                return;
            }
            window.open('https://ditu.amap.com/search?query=' + encodeURIComponent(keyword), '_blank');
        });

        routePreviewNavBtn.addEventListener('click', function () {
            var endPoint = routeEndPoint.value.trim();
            if (!endPoint) {
                setFormError('请先填写终点');
                return;
            }
            var fromValue = '南京航空航天大学(明故宫校区)';
            var navUrl = 'https://uri.amap.com/navigation?type=1' +
                '&from=' + encodeURIComponent(fromValue) +
                '&to=' + encodeURIComponent(endPoint) +
                '&mode=car&policy=1&coordinate=gaode&src=travel-system';
            window.open(navUrl, '_blank');
        });

        tableBody.addEventListener('click', function (e) {
            var editBtn = e.target.closest('.route-edit');
            if (editBtn) {
                var row = rowMap[String(parseIntSafe(editBtn.getAttribute('data-id'), 0))];
                if (!row) {
                    showMsg('未找到路线数据，请刷新后重试');
                    return;
                }
                openForm('edit', row);
                return;
            }
            var delBtn = e.target.closest('.route-del');
            if (delBtn) {
                deleteRoute(parseIntSafe(delBtn.getAttribute('data-id'), 0), delBtn.getAttribute('data-name') || '');
            }
        });

        loadRoutes();
    }

    var module = currentModule();
    if (module === 'scenic') {
        initScenicPage();
    }
    if (module === 'user') {
        initUserPage();
    }
    if (module === 'route') {
        initRoutePage();
    }
})();






