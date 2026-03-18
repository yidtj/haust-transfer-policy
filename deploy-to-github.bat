@echo off
echo ========================================
echo 河南科技大学转专业政策网站 - GitHub部署脚本
echo ========================================
echo.

REM 检查Git是否安装
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo 错误：未找到Git，请先安装Git
    echo 下载地址：https://git-scm.com/download/win
    pause
    exit /b 1
)

echo 步骤1：初始化Git仓库
echo.
if exist ".git" (
    echo 检测到已有Git仓库，跳过初始化
) else (
    git init
    if %errorlevel% neq 0 (
        echo 错误：Git初始化失败
        pause
        exit /b 1
    )
    echo ✓ Git仓库初始化成功
)

echo.
echo 步骤2：添加所有文件到暂存区
git add .
if %errorlevel% neq 0 (
    echo 错误：添加文件失败
    pause
    exit /b 1
)
echo ✓ 文件已添加到暂存区

echo.
echo 步骤3：提交更改
git commit -m "部署河南科技大学转专业政策网站 - 2026年3月17日"
if %errorlevel% neq 0 (
    echo 错误：提交失败
    echo 提示：请先配置Git用户信息
    echo.
    call :configure_git
    goto :retry_commit
)

:commit_success
echo ✓ 提交成功

echo.
echo 步骤4：添加GitHub远程仓库
echo.
echo 请按照以下步骤操作：
echo 1. 访问 https://github.com/new 创建新仓库
echo 2. 仓库名建议：haust-transfer-policy
echo 3. 不要勾选"Initialize this repository with a README"
echo 4. 创建后复制仓库URL
echo.
set /p repo_url="请输入GitHub仓库URL（如 https://github.com/2807397655/hust-transfer-policy）："

if "%repo_url%"=="" (
    echo 错误：未输入仓库URL
    pause
    exit /b 1
)

git remote add origin "%repo_url%"
if %errorlevel% neq 0 (
    echo 警告：添加远程仓库失败，可能已存在
    git remote set-url origin "%repo_url%"
)
echo ✓ 远程仓库配置成功

echo.
echo 步骤5：推送到GitHub
echo 注意：这需要您的GitHub账号密码或Token
echo.
git push -u origin main
if %errorlevel% neq 0 (
    echo 错误：推送失败
    echo.
    echo 可能的原因：
    echo 1. 分支名称不是main（尝试：git push -u origin master）
    echo 2. 认证失败
    echo 3. 网络问题
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo 🎉 网站文件已成功推送到GitHub！
echo ========================================
echo.
echo 接下来请完成以下步骤：
echo.
echo 1. 访问您的GitHub仓库：%repo_url%
echo 2. 点击 Settings（设置）
echo 3. 左侧选择 Pages（页面）
echo 4. 在"Branch"部分选择：main 分支
echo 5. 点击 Save（保存）
echo 6. 等待1-2分钟，访问您的网站：
echo    https://2807397655.github.io/hust-transfer-policy
echo.
echo 如果使用自定义域名，可以在Pages设置中配置
echo.
echo 网站部署完成！🚀
pause
exit /b 0

:configure_git
echo.
echo 配置Git用户信息：
set /p git_name="请输入您的名字（用于Git提交）："
set /p git_email="请输入您的邮箱：2807397655@qq.com"

git config --global user.name "%git_name%"
git config --global user.email "2807397655@qq.com"
echo ✓ Git用户信息配置完成
goto :eof

:retry_commit
echo.
echo 重新尝试提交...
git commit -m "部署河南科技大学转专业政策网站 - 2026年3月17日"
if %errorlevel% neq 0 (
    echo 错误：仍然提交失败
    pause
    exit /b 1
)
goto :commit_success