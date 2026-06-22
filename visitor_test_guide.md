# Visitor后台测试指南

## 测试账户
- **用户名**: test
- **密码**: 123456
- **角色**: 游客 (user_role=0)

## 测试步骤

### 1. 访问登录页面
打开浏览器，访问：http://localhost:8080/travel

### 2. 登录系统
- 在登录页面输入用户名 `test` 和密码 `123456`
- 用户类型选择"游客"（默认已选中）
- 点击"登录系统"按钮

### 3. 进入Visitor后台
登录成功后，系统会自动跳转到Visitor后台页面：
http://localhost:8080/travel/visitor/index

### 4. 验证图片修复效果
在Visitor页面中，检查以下内容：

#### a) 景点图片加载
- 页面应显示"热门景点推荐"区域
- 所有景点卡片应显示对应的景点图片
- 之前缺失的图片（中山陵、玄武湖、南京博物院、南京大屠杀纪念馆）现在应正常显示
- 图片不应显示"图片加载失败"的占位符

#### b) 控制台检查
- 打开浏览器开发者工具（F12）
- 切换到"网络"(Network)标签页
- 刷新页面，检查是否有图片资源的404错误
- 确认以下图片URL返回200状态码：
  - `/travel/images/scenic/zhongshanling.jpg`
  - `/travel/images/scenic/xuanwuhu.jpg`
  - `/travel/images/scenic/nanjingbowuyuan.jpg`
  - `/travel/images/scenic/nanjingdatushaji.jpg`

#### c) 功能测试
- 尝试搜索景点（如输入"中山"）
- 尝试按类型筛选（如选择"自然景观"）
- 点击"查看详情"按钮，查看模态框中的大图是否正常显示
- 测试点赞、试听等功能

## 预期结果
1. 所有景点图片正常加载，无404错误
2. 页面功能正常，无JavaScript错误
3. 数据库中的图片路径正确映射到实际文件

## 问题排查
如果仍有图片加载问题：

1. **检查图片文件是否存在**：
   ```
   src/main/webapp/images/scenic/
     ├── zhongshanling.jpg
     ├── xuanwuhu.jpg
     ├── nanjingbowuyuan.jpg
     └── nanjingdatushaji.jpg
   ```

2. **检查数据库图片路径**：
   ```sql
   SELECT scenic_id, scenic_name, scenic_img FROM scenic_info;
   ```
   确保：
   - 中山陵: `/images/scenic/zhongshanling.jpg`
   - 玄武湖: `/images/scenic/xuanwuhu.jpg`
   - 南京博物院: `/images/scenic/nanjingbowuyuan.jpg`
   - 南京大屠杀纪念馆: `/images/scenic/nanjingdatushaji.jpg`

3. **检查静态资源映射**：
   - 确认`springmvc.xml`中有`<mvc:resources mapping="/images/**" location="/images/"/>`
   - 重启应用使配置生效

## 快速测试命令
可以使用以下PowerShell命令快速验证图片可访问性：
```powershell
$urls = @(
    "http://localhost:8080/travel/images/scenic/zhongshanling.jpg",
    "http://localhost:8080/travel/images/scenic/xuanwuhu.jpg",
    "http://localhost:8080/travel/images/scenic/nanjingbowuyuan.jpg",
    "http://localhost:8080/travel/images/scenic/nanjingdatushaji.jpg"
)
foreach ($url in $urls) {
    $status = (Invoke-WebRequest -Uri $url -UseBasicParsing -Method Head).StatusCode
    Write-Host "$url : $status"
}
```

所有URL都应返回`200`状态码。