@echo off
echo 正在启动河南科技大学转专业政策网站服务器...
echo.

REM 检查是否在正确的目录
if not exist "index.html" (
    echo 错误：找不到index.html文件
    echo 请确保在正确的目录中运行此脚本
    pause
    exit /b 1
)

REM 使用Python的简单HTTP服务器
echo 正在启动Python HTTP服务器...
echo 网站地址：http://localhost:8080
echo 按 Ctrl+C 停止服务器
echo.

REM 尝试使用Python启动服务器
python -m http.server 8080

if errorlevel 1 (
    echo Python启动失败，尝试其他方法...
    echo.
    
    REM 尝试使用PHP启动服务器
    php -S localhost:8080
    
    if errorlevel 1 (
        echo PHP启动失败
        echo.
        echo 请安装以下任一软件来运行网站：
        echo 1. Python 3.x
        echo 2. PHP 5.4+
        echo 3. Node.js 14+
        echo.
        echo 或者直接将文件复制到Web服务器目录中
        pause
        exit /b 1
    )
)

pause