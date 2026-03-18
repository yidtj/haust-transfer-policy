# 河南科技大学转专业政策网站 - 打包到桌面脚本

Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "河南科技大学转专业政策网站 - 打包到桌面工具" -ForegroundColor Yellow
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host ""

# 设置路径
$currentDir = Get-Location
$desktopDir = "$env:USERPROFILE\Desktop\haust-transfer-policy-website"
$zipFile = "$env:USERPROFILE\Desktop\河南科技大学转专业政策网站.zip"

Write-Host "正在创建桌面打包文件夹..." -ForegroundColor Green
Write-Host ""

# 清理并创建目录
if (Test-Path $desktopDir) {
    Write-Host "清理已有文件夹..." -ForegroundColor Yellow
    Remove-Item -Path $desktopDir -Recurse -Force
}

New-Item -ItemType Directory -Path $desktopDir -Force | Out-Null

if (-not (Test-Path $desktopDir)) {
    Write-Host "错误：无法创建桌面文件夹" -ForegroundColor Red
    pause
    exit
}

Write-Host "✓ 桌面文件夹创建完成：$desktopDir" -ForegroundColor Green
Write-Host ""

Write-Host "正在复制核心网站文件..." -ForegroundColor Green
Write-Host ""

# 核心网站文件列表（必须上传的）
$coreFiles = @(
    "index.html",
    "styles.css", 
    "script.js",
    "404.html",
    "robots.txt",
    "sitemap.xml",
    "server.js",
    "package.json"
)

# 部署指南文件
$guideFiles = @(
    "README.md",
    "一键部署指南.txt",
    "无Git部署指南.md",
    "GITHUB_DEPLOY_GUIDE.md",
    "DEPLOYMENT_GUIDE.md"
)

# 复制核心文件
$coreCount = 0
foreach ($file in $coreFiles) {
    $source = Join-Path $currentDir $file
    $dest = Join-Path $desktopDir $file
    
    if (Test-Path $source) {
        Copy-Item -Path $source -Destination $dest -Force
        $coreCount++
    }
}

Write-Host "✓ 核心网站文件复制完成（$coreCount 个文件）" -ForegroundColor Green
Write-Host ""

Write-Host "正在复制部署指南文件..." -ForegroundColor Green
Write-Host ""

# 复制指南文件
$guideCount = 0
foreach ($file in $guideFiles) {
    $source = Join-Path $currentDir $file
    $dest = Join-Path $desktopDir $file
    
    if (Test-Path $source) {
        Copy-Item -Path $source -Destination $dest -Force
        $guideCount++
    }
}

Write-Host "✓ 部署指南文件复制完成（$guideCount 个文件）" -ForegroundColor Green
Write-Host ""

Write-Host "正在创建ZIP压缩包..." -ForegroundColor Green
Write-Host ""

# 创建ZIP文件
if (Test-Path $zipFile) {
    Remove-Item -Path $zipFile -Force
}

Compress-Archive -Path "$desktopDir\*" -DestinationPath $zipFile -Force

if (Test-Path $zipFile) {
    $zipSize = (Get-Item $zipFile).Length
    $zipSizeMB = [math]::Round($zipSize / 1MB, 2)
    
    Write-Host "🎉 打包完成！" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "生成的文件：" -ForegroundColor Yellow
    Write-Host "1. 桌面文件夹：haust-transfer-policy-website" -ForegroundColor White
    Write-Host "   位置：$desktopDir" -ForegroundColor Gray
    Write-Host "   包含：$($coreCount + $guideCount) 个文件" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. 桌面ZIP包：河南科技大学转专业政策网站.zip" -ForegroundColor White
    Write-Host "   位置：$zipFile" -ForegroundColor Gray
    Write-Host "   大小：$zipSizeMB MB" -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Host "⚠️ ZIP创建失败" -ForegroundColor Yellow
    Write-Host "文件夹已创建，请手动压缩" -ForegroundColor Yellow
    Write-Host ""
}

Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "下一步操作指南：" -ForegroundColor Yellow
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "方法A：使用ZIP上传（推荐）" -ForegroundColor Green
Write-Host "1. 找到桌面上的'河南科技大学转专业政策网站.zip'" -ForegroundColor White
Write-Host "2. 登录GitHub：https://github.com" -ForegroundColor White
Write-Host "3. 创建仓库：haust-transfer-policy" -ForegroundColor White
Write-Host "4. 点击'Add file' → 'Upload files'" -ForegroundColor White
Write-Host "5. 上传ZIP文件（自动解压）" -ForegroundColor White
Write-Host "6. 开启GitHub Pages" -ForegroundColor White
Write-Host "7. 访问：https://2807397655.github.io/hust-transfer-policy" -ForegroundColor Cyan
Write-Host ""

Write-Host "方法B：使用文件夹上传" -ForegroundColor Green
Write-Host "1. 进入桌面文件夹'haust-transfer-policy-website'" -ForegroundColor White
Write-Host "2. 选中所有文件" -ForegroundColor White
Write-Host "3. 拖拽到GitHub仓库页面" -ForegroundColor White
Write-Host ""

Write-Host "网站已准备好上传！🚀" -ForegroundColor Cyan
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "按任意键继续..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")