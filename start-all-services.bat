@echo off
echo Starting DMS System...

echo Starting Discovery Service...
start "Discovery Service" cmd /k "cd /d dmss-main\dms-system\discovery-service && mvnw.cmd spring-boot:run"

timeout /t 10 /nobreak >nul

echo Starting Auth Service...
start "Auth Service" cmd /k "cd /d dmss-main\dms-system\auth-service && mvnw.cmd spring-boot:run"

timeout /t 5 /nobreak >nul

echo Starting Gateway Service...
start "Gateway Service" cmd /k "cd /d dmss-main\dms-system\gateway-service && mvnw.cmd spring-boot:run"

timeout /t 5 /nobreak >nul

echo Starting Document Metadata Service...
start "Document Metadata Service" cmd /k "cd /d dmss-main\dms-system\document-metadata-service && mvnw.cmd spring-boot:run"

timeout /t 5 /nobreak >nul

echo Starting File Storage Service...
start "File Storage Service" cmd /k "cd /d dmss-main\dms-system\filestorage-service && mvnw.cmd spring-boot:run"

timeout /t 5 /nobreak >nul

echo Starting Frontend...
start "Frontend" cmd /k "cd /d dmss-main\dms-frontend && npm install && npm start"

echo All services are starting...
echo Frontend will be available at: http://localhost:4200
echo Eureka Dashboard: http://localhost:8761
pause
