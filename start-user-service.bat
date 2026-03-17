@echo off
set MYSQL_PASSWORD=Suji@123
echo Checking if Config Server is up...
:retry
powershell -Command "try { $c = Invoke-WebRequest -Uri http://localhost:8888/actuator/health -UseBasicParsing; exit 0 } catch { exit 1 }"
if errorlevel 1 (
    echo Config Server not ready, waiting 5 seconds...
    timeout /t 5 >nul
    goto retry
)
echo Config Server is ready!
cd services\user-service
.\mvnw.cmd spring-boot:run
