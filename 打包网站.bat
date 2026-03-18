@echo off
echo 河南科技大学转专业政策网站 - 打包工具
echo =========================================
echo.

REM 创建打包目录
if not exist "网站打包" mkdir "网站打包"

echo 正在复制文件...
echo.

REM 复制所有网站文件
copy "index.html" "网站打包\"
copy "styles.css" "网站打包\"
copy "script.js" "网站打包\"
copy "404.html" "网站打包\"
copy "robots.txt" "网站打包\"
copy "sitemap.xml" "网站打包\"
copy "server.js" "网站打包\"
copy "package.json" "网站打包\"
copy "README.md" "网站打包\"
copy "一键部署指南.txt" "网站打包\"
copy "DEPLOYMENT_GUIDE.md" "网站打包\"
copy "GITHUB_DEPLOY_GUIDE.md" "网站打包\"
copy "直接预览.bat" "网站打包\"

echo.
echo ✓ 文件复制完成！

echo.
echo 正在创建ZIP压缩包...
echo.

REM 使用PowerShell创建ZIP
powershell -Command "Compress-Archive -Path '网站打包\*' -DestinationPath '河南科技大学转专业政策网站.zip' -Force"

if exist "河南科技大学转专业政策网站.zip" (
    echo.
    echo 🎉 ZIP打包成功！
    echo.
    echo 生成的ZIP文件：河南科技大学转专业政策网站.zip
    echo 大小：%file_size%
    echo.
    echo 下一步：
    echo 1. 登录 GitHub (https://github.com)
    echo 2. 创建新仓库：haust-transfer-policy
    echo 3. 点击"Add file" → "Upload files"
    echo 4. 上传这个ZIP文件（会自动解压）
    echo 5. 开启GitHub Pages
    echo 6. 访问网站：https://2807397655.github.io/hust-transfer-policy
    echo.
) else (
    echo.
    echo ⚠️ ZIP创建失败
    echo 请手动将"网站打包"文件夹压缩为ZIP
)

echo.
echo 清理临时文件...
rmdir /s /q "网站打包" 2>nul

echo.
echo 完成！
echo 文件已准备好上传到GitHub
pause