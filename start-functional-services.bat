@echo off
set MYSQL_PASSWORD=Suji@123

echo ========================================
echo Starting RevWorkForce Functional Services
echo ========================================

echo [1/9] Starting Config Server...
start "Config Server" cmd /k "cd infrastructure\config-server && .\mvnw.cmd spring-boot:run"
echo Waiting for Config Server to initialize (30s)...
timeout /t 30

echo [2/9] Starting Eureka Server...
start "Eureka Server" cmd /k "cd infrastructure\eureka-server && .\mvnw.cmd spring-boot:run"
timeout /t 20

echo [3/9] Starting API Gateway...
start "API Gateway" cmd /k "cd infrastructure\api-gateway && .\mvnw.cmd spring-boot:run"
timeout /t 20

echo [4/9] Starting User Service...
start "User Service" cmd /k "cd services\user-service && .\mvnw.cmd spring-boot:run"
timeout /t 15

echo [5/9] Starting Notification Service...
start "Notification Service" cmd /k "cd services\notification-service && .\mvnw.cmd spring-boot:run"
timeout /t 10

echo [6/9] Starting Employee Management Service...
start "Employee Mgmt" cmd /k "cd services\employee-management-service && .\mvnw.cmd spring-boot:run"
timeout /t 10

echo [7/9] Starting Leave Service...
start "Leave Service" cmd /k "cd services\leave-service && .\mvnw.cmd spring-boot:run"
timeout /t 10

echo [8/9] Starting Performance Service...
start "Performance Service" cmd /k "cd services\performance-service && .\mvnw.cmd spring-boot:run"
timeout /t 10

echo [9/9] Starting Reporting Service...
start "Reporting Service" cmd /k "cd services\reporting-service && .\mvnw.cmd spring-boot:run"
timeout /t 10

echo.
echo All backend services are starting!
echo Once they are ready, run: start-frontend.bat
pause
