@echo off
echo Checking health of all RevTicket microservices...
echo.

echo API Gateway (8080):
curl -s http://localhost:8080/actuator/health 2>nul || echo Service not responding

echo.
echo User Service (8081):
curl -s http://localhost:8081/actuator/health 2>nul || echo Service not responding

echo.
echo Movie Service (8082):
curl -s http://localhost:8082/actuator/health 2>nul || echo Service not responding

echo.
echo Theater Service (8083):
curl -s http://localhost:8083/actuator/health 2>nul || echo Service not responding

echo.
echo Showtime Service (8084):
curl -s http://localhost:8084/actuator/health 2>nul || echo Service not responding

echo.
echo Booking Service (8085):
curl -s http://localhost:8085/actuator/health 2>nul || echo Service not responding

echo.
echo Payment Service (8086):
curl -s http://localhost:8086/actuator/health 2>nul || echo Service not responding

echo.
echo Review Service (8087):
curl -s http://localhost:8087/actuator/health 2>nul || echo Service not responding

echo.
echo Search Service (8088):
curl -s http://localhost:8088/actuator/health 2>nul || echo Service not responding

echo.
echo Notification Service (8089):
curl -s http://localhost:8089/actuator/health 2>nul || echo Service not responding

echo.
echo Settings Service (8090):
curl -s http://localhost:8090/actuator/health 2>nul || echo Service not responding

echo.
echo Dashboard Service (8091):
curl -s http://localhost:8091/actuator/health 2>nul || echo Service not responding

echo.
echo Health check complete!
echo Visit Consul dashboard: http://localhost:8500