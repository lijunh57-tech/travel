# 高德地图导航URL适配方案

## 一、需求分析

### 用户提供的URL格式
```
https://ditu.amap.com/dir?type=car&from[lnglat]=118.8219,32.0415&from[name]=南京航空航天大学(明故宫校区)&from[id]=1772792534000-from&to[adcode]=320102&to[name]=中山陵风景区(东门)&to[id]=B00190AC8N-to&to[poitype]=991400&to[lnglat]=118.85555399999998,32.056353&to[modxy]=118.851645,32.0476&src=travel-system&innersrc=uriapi&policy=1
```

### 现有系统数据
- 景点名称（文本）: `scenicName`
- 景点地址（文本）: `address`
- 推荐起点（文本）: `recommendStartPoint`
- 推荐终点（文本）: `recommendEndPoint`

---

## 二、URL参数对比

### 新版ditu.amap.com/dir参数
| 参数 | 说明 | 示例值 |
|------|------|--------|
| type | 出行方式 | car |
| from[lnglat] | 起点坐标 | 118.8219,32.0415 |
| from[name] | 起点名称 | 南京航空航天大学(明故宫校区) |
| from[id] | 起点ID | 1772792534000-from |
| to[adcode] | 终点区域编码 | 320102 |
| to[name] | 终点名称 | 中山陵风景区(东门) |
| to[id] | 终点ID | B00190AC8N-to |
| to[poitype] | POI类型 | 991400 |
| to[lnglat] | 终点坐标 | 118.85555399999998,32.056353 |
| to[modxy] | 终点偏移坐标 | 118.851645,32.0476 |
| src | 来源标识 | travel-system |
| innersrc | 内部来源 | uriapi |
| policy | 导航策略 | 1 |

### 旧版uri.amap.com/navigation参数（当前系统使用）
| 参数 | 说明 | 示例值 |
|------|------|--------|
| type | 导航类型 | 1 |
| from | 起点 | 名称,经度,纬度 |
| to | 终点 | 名称,经度,纬度 |
| mode | 出行方式 | car |
| policy | 导航策略 | 1 |
| coordinate | 坐标系 | gaode |
| src | 来源标识 | travel-system |

---

## 三、解决方案

### 方案A：使用新版ditu.amap.com/dir API（推荐）

#### 优势
1. 界面更美观，体验更好
2. 支持更多参数，定位更精准
3. 与您提供的URL格式完全一致

#### 实现步骤

1. **扩展坐标映射表**
   - 在 `visitor.js` 中添加更多景点坐标
   - 支持从数据库动态加载坐标

2. **创建URL生成函数**
   ```javascript
   function buildAmapDirUrl(startName, startLng, startLat, endName, endLng, endLat, endAdcode, endPoiType) {
       var params = {
           'type': 'car',
           'from[lnglat]': startLng + ',' + startLat,
           'from[name]': startName,
           'from[id]': Date.now() + '-from',
           'to[adcode]': endAdcode || '320100', // 默认南京
           'to[name]': endName,
           'to[id]': Date.now() + '-to',
           'to[poitype]': endPoiType || '991400',
           'to[lnglat]': endLng + ',' + endLat,
           'to[modxy]': endLng + ',' + endLat,
           'src': 'travel-system',
           'innersrc': 'uriapi',
           'policy': '1'
       };
       
       var url = 'https://ditu.amap.com/dir?';
       for (var key in params) {
           url += key + '=' + encodeURIComponent(params[key]) + '&';
       }
       return url.slice(0, -1);
   }
   ```

3. **更新导航逻辑**
   - 修改 `window.openNavigation` 函数
   - 使用新版URL格式

### 方案B：继续使用旧版uri.amap.com（保守方案）

#### 优势
1. 实现简单，无需大改
2. 稳定性已验证

#### 实现步骤
1. 完善坐标映射表
2. 确保文本名称能正确匹配坐标

---

## 四、推荐方案

**建议采用方案A**，因为：
1. 与您提供的URL格式一致
2. 高德新版API体验更好
3. 可以处理您手中的文本数据

---

## 五、实施计划

### 第一步：扩展景点坐标数据
- 在 `visitor.js` 的 `nanjingScenicCoords` 对象中添加更多景点
- 或创建后端API从数据库加载坐标

### 第二步：实现URL生成函数
- 创建 `buildAmapDirUrl` 函数
- 支持从文本名称自动获取坐标

### 第三步：更新导航调用逻辑
- 修改 `openNavigation` 函数
- 使用新版URL格式打开高德地图

### 第四步：测试验证
- 测试各个景点的导航功能
- 确保URL正确生成

---

## 六、需要确认的问题

1. **您希望使用新版ditu.amap.com还是旧版uri.amap.com？**
   - 新版：界面更美观
   - 旧版：实现简单

2. **您的景点数据中是否包含坐标信息？**
   - 如果有：可以直接使用
   - 如果没有：需要通过文本名称匹配坐标

3. **是否需要支持用户自定义起点？**
   - 是：需要添加起点选择功能
   - 否：使用固定起点（如南京航空航天大学）