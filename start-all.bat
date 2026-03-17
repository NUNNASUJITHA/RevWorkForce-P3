@echo off
setlocal enabledelayedexpansion

echo ========================================
echo Starting RevWorkForce complete setup
echo ========================================
echo.

REM Check if MySQL is running
netstat -an | findstr "3306" >nul
if errorlevel 1 (
    echo [WARNING] MySQL is not running on port 3306!
    echo Please start MySQL first. Trying to continue anyway...
    echo.
)

set MYSQL_PASSWORD=Suji@123

echo [1/10] Starting Infrastructure: Config Server...
start "Config Server" cmd /k "cd infrastructure\config-server && mvnw.cmd spring-boot:run"
timeout /t 30 /nobreak

echo [2/10] Starting Infrastructure: Eureka Server...
start "Eureka Server" cmd /k "cd infrastructure\eureka-server && mvnw.cmd spring-boot:run"
timeout /t 30 /nobreak

echo [3/10] Starting Infrastructure: API Gateway...
start "API Gateway" cmd /k "cd infrastructure\api-gateway && mvnw.cmd spring-boot:run"
timeout /t 20 /nobreak


echo [4/10] Starting Service: User Service...
start "User Service" cmd /k "cd services\user-service && mvnw.cmd spring-boot:run"
timeout /t 15 /nobreak

echo [5/10] Starting Service: Notification Service...
start "Notification Service" cmd /k "cd services\notification-service && mvnw.cmd spring-boot:run"
timeout /t 10 /nobreak

echo [6/10] Starting Service: Employee Management Service...
start "Employee Management Service" cmd /k "cd services\employee-management-service && mvnw.cmd spring-boot:run"
timeout /t 10 /nobreak

echo [7/10] Starting Service: Leave Service...
start "Leave Service" cmd /k "cd services\leave-service && mvnw.cmd spring-boot:run"
timeout /t 10 /nobreak

echo [8/10] Starting Service: Performance Service...
start "Performance Service" cmd /k "cd services\performance-service && mvnw.cmd spring-boot:run"
timeout /t 10 /nobreak

echo [9/10] Starting Service: Reporting Service...
start "Reporting Service" cmd /k "cd services\reporting-service && mvnw.cmd spring-boot:run"
timeout /t 10 /nobreak


echo [10/10] Starting Frontend: Angular UI...
cd frontend\revworkforce-ui
if not exist node_modules (
    echo [INFO] node_modules not found. Installing dependencies...
    call npm install
)
start "RevWorkforce UI" cmd /k "npm start"
cd ..\..

echo.
echo ========================================
echo All services are starting...
echo ========================================
echo.
echo Dashboard/Links:
echo ----------------------------------------
echo Config Server:      http://localhost:8888
echo Eureka Dashboard:   http://localhost:8761
echo API Gateway:        http://localhost:8090
echo Frontend Platform:  http://localhost:4200
echo.
echo Microservice Ports:
echo ----------------------------------------
echo User Service:       8081
echo Leave Service:      8082
echo Performance Service: 8083
echo Employee Mgmt:      8084
echo Notification:       8085
echo Reporting:          8086
echo.
echo Use stop-all.bat to shut down all processes.
echo.
pause
