# GitHub Pages 部署指南 - 手把手教程

## 📋 准备工作

### 1. 安装Git（如果未安装）
- 下载地址：https://git-scm.com/download/win
- 安装时全部使用默认选项

### 2. 准备好您的网站文件
所有文件已在当前文件夹中：
- `index.html` (主页面)
- `styles.css` (样式文件)
- `script.js` (交互脚本)
- 其他支持文件

## 🚀 部署步骤（10分钟完成）

### 步骤1：创建GitHub仓库
1. 登录GitHub：https://github.com
2. 点击右上角 "+" → "New repository"
3. 填写信息：
   - Repository name: `haust-transfer-policy` (建议)
   - Description: `河南科技大学转专业政策网站`
   - 选择：Public（公开）
   - **不要勾选** "Initialize this repository with a README"
4. 点击 "Create repository"

### 步骤2：上传文件到GitHub

#### 方法A：使用Git命令（推荐）
1. 打开命令提示符（CMD）或Git Bash
2. 进入网站文件夹：
   ```bash
   cd "C:\Users\chfj\WorkBuddy\20260317103538"
   ```

3. 依次执行以下命令：
   ```bash
   # 初始化Git仓库
   git init
   
   # 配置用户信息（使用您的信息）
   git config --global user.name "您的名字"
   git config --global user.email "2807397655@qq.com"
   
   # 添加所有文件
   git add .
   
   # 提交更改
   git commit -m "部署河南科技大学转专业政策网站"
   
   # 添加远程仓库（替换为您的仓库URL）
   git remote add origin https://github.com/2807397655/hust-transfer-policy.git
   
   # 推送到GitHub
   git push -u origin main
   ```

#### 方法B：使用网页上传（简单）
1. 在新建的GitHub仓库页面
2. 点击 "uploading an existing file"
3. 拖拽所有文件到上传区域
4. 点击 "Commit changes"

### 步骤3：开启GitHub Pages

1. 进入您的仓库页面
2. 点击 "Settings"（设置）
3. 左侧选择 "Pages"（页面）
4. 在 "Branch" 部分：
   - 选择：`main` 分支
   - 文件夹：`/(root)` 根目录
5. 点击 "Save"（保存）

### 步骤4：访问您的网站

等待约1-2分钟，然后访问：
```
https://2807397655.github.io/hust-transfer-policy
```

**注意**：将 `2807397655` 替换为您的GitHub用户名

## 🔧 常见问题解决

### 问题1：Git push需要用户名密码
**解决方案**：
1. 使用GitHub Token替代密码：
   - GitHub → Settings → Developer settings → Personal access tokens
   - 创建新token（选择repo权限）
   - 使用token作为密码

2. 或使用SSH密钥：
   ```bash
   # 生成SSH密钥
   ssh-keygen -t ed25519 -C "2807397655@qq.com"
   
   # 将公钥添加到GitHub
   # GitHub → Settings → SSH and GPG keys
   ```

### 问题2：分支名称错误
如果提示 `error: src refspec main does not match any`：
```bash
# 尝试使用master分支
git push -u origin master
```

然后在GitHub Pages设置中选择 `master` 分支。

### 问题3：网站显示404
1. 检查Pages设置是否正确
2. 确保 `index.html` 在根目录
3. 等待几分钟再刷新
4. 清除浏览器缓存

## 📱 测试网站

部署后，请测试：
1. ✅ 主页面能正常打开
2. ✅ 所有链接正常工作
3. ✅ 移动端显示正常
4. ✅ 表单和交互功能正常

## 🔍 搜索引擎提交

网站上线后，提交到搜索引擎：

### 1. 百度站长平台
- 地址：https://ziyuan.baidu.com
- 添加网站并验证
- 提交sitemap：`https://2807397655.github.io/hust-transfer-policy/sitemap.xml`

### 2. Google Search Console
- 地址：https://search.google.com/search-console
- 添加属性
- 提交sitemap

## 📊 网站统计（可选）

### 添加Google Analytics
1. 注册Google Analytics账号
2. 获取跟踪ID：`G-XXXXXXXXXX`
3. 编辑 `index.html`，替换第15行的 `G-EXAMPLE`

### 添加百度统计
1. 注册百度统计账号
2. 获取统计代码
3. 添加到 `index.html` 的 `<head>` 部分

## 🔄 更新网站内容

### 如何更新政策信息
1. 本地修改文件
2. 使用Git更新：
   ```bash
   git add .
   git commit -m "更新政策信息"
   git push
   ```
3. 自动部署（GitHub Pages会自动更新）

### 定期更新建议
- 每年3月更新转专业政策
- 及时更新学院要求
- 保持联系方式准确

## 🛡️ 安全建议

### 1. 保护GitHub账号
- 启用双重认证
- 定期更改密码
- 使用强密码

### 2. 网站安全
- GitHub Pages自动提供HTTPS
- 定期备份网站文件
- 监控网站访问日志

## 📞 获取帮助

### 遇到问题？
1. 查看GitHub文档：https://docs.github.com/pages
2. 搜索错误信息
3. 联系技术支持

### 部署成功标志
- ✅ 能通过 https://用户名.github.io/仓库名 访问
- ✅ 所有页面显示正常
- ✅ 移动端适配良好
- ✅ 搜索引擎能收录

---

## 🎉 恭喜！

您的网站已成功部署到GitHub Pages！现在：
1. 任何人都可以通过URL访问您的网站
2. 搜索引擎可以找到您的网站
3. 您可以随时更新内容
4. 完全免费，无需维护服务器

**网站地址**：`https://2807397655.github.io/hust-transfer-policy`

**最后更新**：2026年3月17日