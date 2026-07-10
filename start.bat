@echo off
chcp 65001 >nul
echo ============================================
echo     足球队数据管理系统 - 一键启动脚本
echo ============================================
echo.

set PROJECT_DIR=%~dp0
set BACKEND_DIR=%PROJECT_DIR%ruoyi-admin
set FRONTEND_DIR=%PROJECT_DIR%ruoyi-ui

echo [1/4] 检查环境...
where mvn >nul 2>&1 || (
    echo [错误] 未找到 Maven，请配置环境变量 MAVEN_HOME
    pause
    exit /b 1
)
where npm >nul 2>&1 || (
    echo [错误] 未找到 Node.js，请配置环境变量 PATH
    pause
    exit /b 1
)
echo [OK] 环境检查通过
echo.

echo [2/4] 编译后端项目...
cd "%PROJECT_DIR%"
call mvn clean compile -DskipTests -q
if %errorlevel% neq 0 (
    echo [错误] 后端编译失败
    pause
    exit /b 1
)
echo [OK] 后端编译成功
echo.

echo [3/4] 启动后端服务...
start "后端服务" cmd /k "cd /d "%BACKEND_DIR%" && mvn spring-boot:run"
echo [OK] 后端服务启动中 (端口: 8080)
echo.

echo [4/4] 启动前端服务...
cd "%FRONTEND_DIR%"
call npm install >nul 2>&1
if %errorlevel% neq 0 (
    echo [警告] npm install 失败，尝试继续启动...
)
start "前端服务" cmd /k "cd /d "%FRONTEND_DIR%" && npm run dev"
echo [OK] 前端服务启动中 (端口: 80)
echo.

echo ============================================
echo     启动完成！
echo     后端地址: http://localhost:8080
echo     前端地址: http://localhost
echo ============================================
echo.
echo 按任意键关闭此窗口...
pause >nul