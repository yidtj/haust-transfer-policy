@echo off
echo ===================================================
echo 河南科技大学转专业政策网站 - 打包到桌面工具
echo ===================================================
echo.

echo 正在创建桌面打包文件夹...
echo.

REM 创建桌面目录
set "desktop_dir=%USERPROFILE%\Desktop\haust-transfer-policy-website"
if exist "%desktop_dir%" (
    echo 清理已有文件夹...
    rmdir /s /q "%desktop_dir%" 2>nul
)

mkdir "%desktop_dir%"
if not exist "%desktop_dir%" (
    echo 错误：无法创建桌面文件夹
    pause
    exit /b 1
)

echo ✓ 桌面文件夹创建完成：%desktop_dir%
echo.

echo 正在复制核心网站文件...
echo.

REM 复制核心网站文件（必须上传的）
copy "index.html" "%desktop_dir%\"
copy "styles.css" "%desktop_dir%\"
copy "script.js" "%desktop_dir%\"
copy "404.html" "%desktop_dir%\"
copy "robots.txt" "%desktop_dir%\"
copy "sitemap.xml" "%desktop_dir%\"
copy "server.js" "%desktop_dir%\"
copy "package.json" "%desktop_dir%\"

echo ✓ 核心网站文件复制完成（8个文件）
echo.

echo 正在复制部署指南文件...
echo.

REM 复制部署指南文件
copy "README.md" "%desktop_dir%\"
copy "一键部署指南.txt" "%desktop_dir%\"
copy "无Git部署指南.md" "%desktop_dir%\"
copy "GITHUB_DEPLOY_GUIDE.md" "%desktop_dir%\"
copy "DEPLOYMENT_GUIDE.md" "%desktop_dir%"

echo ✓ 部署指南文件复制完成（5个文件）
echo.

echo 正在创建ZIP压缩包...
echo.

REM 进入桌面目录创建ZIP
cd /d "%desktop_dir%\.."
powershell -Command "Compress-Archive -Path 'haust-transfer-policy-website\*' -DestinationPath '河南科技大学转专业政策网站.zip' -Force"

if exist "河南科技大学转专业政策网站.zip" (
    echo.
    echo 🎉 打包完成！
    echo.
    echo 生成的文件：
    echo 1. 桌面文件夹：haust-transfer-policy-website（包含所有文件）
    echo 2. 桌面ZIP包：河南科技大学转专业政策网站.zip（可直接上传）
    echo.
) else (
    echo.
    echo ⚠️ ZIP创建失败
    echo 文件夹已创建，请手动压缩
)

echo.
echo ===================================================
echo 下一步操作指南：
echo ===================================================
echo.
echo 方法A：使用ZIP上传（推荐）
echo 1. 找到桌面上的"河南科技大学转专业政策网站.zip"
echo 2. 登录GitHub：https://github.com
echo 3. 创建仓库：haust-transfer-policy
echo 4. 点击"Add file" → "Upload files"
echo 5. 上传ZIP文件（自动解压）
echo 6. 开启GitHub Pages
echo 7. 访问：https://2807397655.github.io/hust-transfer-policy
echo.
echo 方法B：使用文件夹上传
echo 1. 进入桌面文件夹"haust-transfer-policy-website"
echo 2. 选中所有文件
echo 3. 拖拽到GitHub仓库页面
echo.
echo 网站已准备好上传！🚀
echo ===================================================
pause