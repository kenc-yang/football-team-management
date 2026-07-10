@echo off
chcp 65001 >nul
echo ============================================
echo     足球队数据管理系统 - 一键停止脚本
echo ============================================
echo.

echo [1/2] 停止后端服务...
taskkill /f /im java.exe >nul 2>&1
echo [OK] 后端服务已停止
echo.

echo [2/2] 停止前端服务...
taskkill /f /im node.exe >nul 2>&1
echo [OK] 前端服务已停止
echo.

echo ============================================
echo     所有服务已停止
echo ============================================
echo.
echo 按任意键关闭此窗口...
pause >nul