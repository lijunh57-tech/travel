@echo off
chcp 65001 >nul
echo ========================================
echo  旅游管理系统 - 服务关闭脚本
echo ========================================
echo.

setlocal enabledelayedexpansion

REM 检查是否以管理员身份运行
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [警告] 建议以管理员身份运行此脚本以确保完全终止进程。
    echo.
)

REM 设置进程名称
set "TOMCAT_PROCESS=java.exe"
set "MAVEN_PROCESS=mvn"

echo [信息] 正在查找运行中的Tomcat服务器进程...

REM 方法1：优雅停止 - 尝试通过Maven停止Tomcat
echo [步骤1] 尝试优雅停止Maven Tomcat插件...
call :try_graceful_stop

REM 方法2：强制终止Java进程
echo [步骤2] 强制终止Java/Tomcat进程...
call :force_kill_java

REM 方法3：清理可能残留的进程
echo [步骤3] 清理残留进程...
call :cleanup_residual

echo.
echo [完成] 服务关闭完成！
echo.
echo 提示：如果需要重新启动，请运行 run.bat 或 start_app.bat
echo ========================================
pause
exit /b 0

:try_graceful_stop
REM 查找Maven进程并发送Ctrl+C信号（模拟）
REM 由于Windows批处理限制，我们尝试找到并终止进程
tasklist /fi "imagename eq %TOMCAT_PROCESS%" | find /i "%TOMCAT_PROCESS%" >nul
if %errorlevel% equ 0 (
    echo   检测到Java进程，正在尝试终止...
    taskkill /f /im %TOMCAT_PROCESS% >nul 2>&1
    if %errorlevel% equ 0 (
        echo   成功终止Java进程。
    ) else (
        echo   无法终止Java进程，可能需要管理员权限。
    )
) else (
    echo   未找到运行的Java进程。
)
goto :eof

:force_kill_java
REM 强制终止所有相关的Java进程
for /f "tokens=2" %%i in ('tasklist ^| findstr /i "java"') do (
    echo   终止进程PID: %%i
    taskkill /f /pid %%i >nul 2>&1
)

REM 也终止可能的Tomcat7进程
taskkill /f /im tomcat7.exe 2>nul
taskkill /f /im tomcat.exe 2>nul
goto :eof

:cleanup_residual
REM 清理可能残留的临时文件和端口占用
echo   清理端口占用（如果需要）...
REM 查找占用8080端口的进程，跳过PID为0的行
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8080') do (
    set "pid=%%a"
    if not "!pid!"=="" (
        REM 检查PID是否为有效数字（非0）
        if !pid! gtr 0 (
            echo   发现端口8080被进程PID !pid! 占用，正在终止...
            taskkill /f /pid !pid! >nul 2>&1
            if !errorlevel! equ 0 (
                echo     成功终止进程 !pid!。
            ) else (
                echo     无法终止进程 !pid!（可能已结束或无权限）。
            )
        )
    )
)

REM 清理target目录中的临时文件（可选）
if exist target\tomcat\logs\* (
    echo   清理Tomcat日志文件...
    del /q target\tomcat\logs\* >nul 2>&1
) else (
    echo   未找到Tomcat日志文件，跳过清理。
)
goto :eof