@echo off
@echo off
setlocal
cd /d "%~dp0"
set "LOG=%~dp0target\tomcat_run.log"
echo --------------------------------------------------------------------
echo Starting travel-system via Maven (Tomcat7 plugin)...
echo Logs: "%LOG%"
echo --------------------------------------------------------------------
if exist "%LOG%" del /q "%LOG%"
call mvn tomcat7:run > "%LOG%" 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Maven/Tomcat failed (see target\tomcat_run.log)
) else (
    echo Tomcat exited cleanly.
)
endlocal
