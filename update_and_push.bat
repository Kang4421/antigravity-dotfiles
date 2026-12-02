@echo off
setlocal
chcp 65001 > nul
title Antigravity Dotfiles - Auto Update ^& Push

echo ==========================================================
echo   Antigravity Dotfiles Auto Sync ^& Git Push
echo ==========================================================
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync.ps1" %*
set "EXIT_CODE=%ERRORLEVEL%"

echo.
echo ==========================================================
if "%EXIT_CODE%"=="0" (
    echo 작업을 완료했습니다. 창을 닫으려면 아무 키나 누르세요...
) else (
    echo [오류] 작업 중 문제가 발생했습니다. ^(종료 코드: %EXIT_CODE%^)
    echo 위 로그를 확인한 뒤 창을 닫으려면 아무 키나 누르세요...
)
echo ==========================================================
pause > nul
exit /b %EXIT_CODE%
