@echo off
echo Démarrage de l'architecture micro-services
echo =====================================

echo 1. Démarrage d'Eureka Server (port 8761)...
start "Eureka Server" cmd /c "mvn spring-boot:run"

echo 2. Attente de 10 secondes pour Eureka...
timeout /t 10

echo 3. Démarrage du Service Client (port 8081)...
start "Service Client" cmd /c "cd service-client && mvn spring-boot:run"

echo 4. Attente de 15 secondes pour Service Client...
timeout /t 15

echo 5. Démarrage du Service Car (port 8082)...
start "Service Car" cmd /c "cd service-car && mvn spring-boot:run"

echo =====================================
echo Services en cours de démarrage...
echo Eureka Server: http://localhost:8761
echo Service Client: http://localhost:8081
echo Service Car: http://localhost:8082
echo =====================================
pause
