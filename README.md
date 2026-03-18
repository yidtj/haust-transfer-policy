# 河南科技大学转专业政策网站

一个专门提供河南科技大学近3年转专业政策信息的网站，包含政策总览、申请流程、学院要求、常见问题等完整信息。

## 🌐 网站功能

- **政策总览**：2024-2026年转专业政策详细解析
- **申请流程**：完整的转专业申请步骤和时间安排
- **学院要求**：各学院转专业的具体要求和名额
- **常见问题**：转专业相关疑问解答
- **响应式设计**：适配各种设备屏幕
- **SEO优化**：搜索引擎友好，便于查找

## 📁 项目结构

```
├── index.html          # 主页面
├── styles.css          # 样式文件
├── script.js           # 交互脚本
├── server.js           # Node.js服务器
├── 404.html            # 404错误页面
├── robots.txt          # 搜索引擎爬虫规则
├── sitemap.xml         # 网站地图
├── package.json        # 项目配置
└── README.md           # 项目说明
```

## 🚀 快速开始

### 本地运行

1. 确保已安装 Node.js (版本 >= 14.0.0)
2. 克隆或下载项目文件
3. 在项目目录中运行：

```bash
# 启动本地服务器
node server.js

# 或直接运行
npm start
```

4. 打开浏览器访问：http://localhost:3000

### 部署到服务器

#### 方法一：使用Node.js服务器

1. 将项目文件上传到服务器
2. 安装Node.js（如果未安装）
3. 在项目目录运行：
```bash
npm install
npm start
```

4. 使用PM2保持进程运行：
```bash
npm install -g pm2
pm2 start server.js --name "haust-transfer-policy"
pm2 save
pm2 startup
```

#### 方法二：使用Nginx + Node.js

1. 配置Nginx反向代理：
```nginx
server {
    listen 80;
    server_name your-domain.com;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

2. 设置SSL证书（推荐）：
```bash
# 使用Certbot获取免费SSL证书
sudo apt-get install certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com
```

#### 方法三：静态托管服务

网站也可以作为静态文件托管在：
- GitHub Pages
- Netlify
- Vercel
- 腾讯云COS
- 阿里云OSS

## 🔧 技术特性

### 前端技术
- **HTML5**：语义化标签，结构清晰
- **CSS3**：Flexbox/Grid布局，响应式设计
- **JavaScript**：原生JS，无框架依赖
- **Font Awesome**：图标库
- **Google Fonts**：字体优化

### SEO优化
- 语义化HTML结构
- Meta标签优化
- robots.txt和sitemap.xml
- 结构化数据（可添加）
- 页面加载速度优化

### 性能优化
- 图片懒加载（可扩展）
- CSS/JS压缩
- 浏览器缓存策略
- 代码分割（可扩展）

## 📱 响应式设计

网站支持以下设备：
- 桌面电脑（≥1200px）
- 平板电脑（768px-1199px）
- 手机设备（≤767px）

## 🔍 搜索引擎优化

### 关键词
- 河南科技大学转专业
- 转专业政策2024-2026
- 转专业申请条件
- 转专业流程
- 各学院转专业要求

### Meta标签优化
```html
<meta name="description" content="河南科技大学近3年转专业政策全解析...">
<meta name="keywords" content="河南科技大学,转专业,政策,2024,2025,2026">
<meta name="author" content="河南科技大学转专业政策网站">
```

### 结构化数据（可添加）
```json
{
  "@context": "https://schema.org",
  "@type": "WebSite",
  "name": "河南科技大学转专业政策指南",
  "description": "提供河南科技大学转专业政策信息",
  "url": "https://your-domain.com"
}
```

## 📊 网站分析

### 访问统计
- 可集成Google Analytics
- 可集成百度统计
- 自定义访问计数器

### 性能监控
- Google PageSpeed Insights
- Lighthouse审计
- Web Vitals指标

## 📝 内容更新

### 政策信息更新
1. 编辑`index.html`文件中的相关内容
2. 更新各学院要求表格
3. 修改时间线和流程信息
4. 更新常见问题部分

### 定期维护
- 每月检查政策是否有更新
- 每季度更新网站内容
- 每年更新年份信息

## 🛡️ 安全考虑

1. **输入验证**：所有用户输入都经过验证
2. **HTTPS**：强制使用SSL证书
3. **CSP头**：内容安全策略
4. **XSS防护**：输出编码
5. **CSRF防护**：令牌验证

## 📈 扩展功能（可选）

### 计划添加的功能
- [ ] 用户评论系统
- [ ] 政策更新订阅
- [ ] 在线咨询功能
- [ ] PDF政策文件下载
- [ ] 多语言支持
- [ ] 暗色模式

### API集成
- 学校官方API（如果提供）
- 天气信息API
- 地图定位API

## 🤝 贡献指南

1. Fork本仓库
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 📞 联系方式

- 网站：https://your-domain.com
- 邮箱：contact@your-domain.com
- 问题反馈：[GitHub Issues](https://github.com/example/hust-transfer-policy-website/issues)

## 🙏 致谢

- 河南科技大学官方网站
- 各学院官网信息
- 所有提供政策信息的相关部门
- 使用本网站的学生和访客

---

**最后更新：2026年3月17日**

**注意**：本网站内容根据公开信息整理，具体政策以河南科技大学官方发布为准。