@echo off
REM =========================================
REM Full Auto Restart Load-Balance Projects
REM =========================================

REM 1. Restart MySQL Load Balance
echo ================================
echo 1. Restart MySQL Load Balance
echo ================================
pushd "1-load-balance-mysql"
REM Bypass any internal pause by redirecting input
call docker_restart.bat <nul
popd
timeout /t 1 /nobreak >nul

REM 2. Restart File Load Balance
echo ================================
echo 2. Restart File Load Balance
echo ================================
pushd "2-load-balance-file"
call restart-file.bat <nul
popd
timeout /t 1 /nobreak >nul

REM 3. Restart Nginx Load Balance
echo ================================
echo 3. Restart Nginx Load Balance
echo ================================
pushd "3-load-balance-nginx"
call restart-nginx.bat <nul
popd
timeout /t 1 /nobreak >nul

REM 4. Restart API Load Balance
echo ================================
echo 4. Restart API Load Balance
echo ================================
pushd "4-load-balance-api"
call docker-restart.bat <nul
popd
timeout /t 1 /nobreak >nul

REM 5. Restart Angular Load Balance
echo ================================
echo 5. Restart Angular Load Balance
echo ================================
pushd "5-load-balance-ng"
call ng-docker-restart.bat <nul
popd
timeout /t 1 /nobreak >nul

echo ================================
echo All load-balance projects restarted successfully!
echo ================================

@REM :: -----------------------------------
@REM :: Get Wi-Fi IPv4 address dynamically
@REM :: -----------------------------------
@REM set "IP="
@REM for /f "tokens=2 delims=:" %%A in ('ipconfig ^| findstr /C:"Wireless LAN adapter Wi-Fi" /C:"IPv4 Address"') do (
@REM     set "line=%%A"
@REM     set "line=!line: =!"
@REM     if not "!line!"=="" set "IP=!line!"
@REM )

@REM :: -----------------------------------
@REM :: Display access info
@REM :: -----------------------------------
@REM echo.
@REM echo ==========================================
@REM echo - Cloud Beaver -
@REM echo.
@REM echo user: root, password: !Sys@dmin1
@REM echo Access URL: http://%IP%:8978
@REM echo ==========================================
@REM echo.

@REM echo.
@REM echo ==========================================
@REM echo File Storage (MinIO) is now running!
@REM echo.
@REM echo user: admin, password: admin123
@REM echo Access it at: http://%IP%:9001
@REM echo ==========================================
@REM echo.


@REM echo.
@REM echo ==========================================
@REM echo  Nginx Load Balancer is now running!
@REM echo.
@REM echo Angular SSR (ng)  = http://load-balance-dev.local:8080
@REM echo Spring Boot (API) = http://load-balance-dev.local:8080/api/process/10
@REM echo.
@REM echo Swagger UI  (Web) = http://load-balance-dev.local:8080/api/process/10
@REM echo Nginx (health)    = http://load-balance-dev.local:8080/health
@REM echo Nginx (lb-health) = http://load-balance-dev.local:8080/lb-health
@REM echo Nginx (lb-mem) = http://load-balance-dev.local:8080/lb-mem
@REM echo ==========================================
@REM echo.

REM Keep command prompt open
cmd /k

