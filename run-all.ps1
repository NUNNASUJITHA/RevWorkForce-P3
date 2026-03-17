# run-all.ps1
# This script orchestrates the startup of all services using Docker Compose.

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting RevWorkForce with Docker Compose" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Docker is running
docker info >$null 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Docker is not running. Please start Docker Desktop and try again." -ForegroundColor Red
    exit 1
}

Write-Host "[1/2] Building and Starting Services..." -ForegroundColor Green
docker-compose up -d --build

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "All services are built and starting!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Dashboard/Links:"
    Write-Host "----------------------------------------"
    Write-Host "Config Server:      http://localhost:8888"
    Write-Host "Eureka Dashboard:   http://localhost:8761"
    Write-Host "API Gateway:        http://localhost:8080"
    Write-Host "Frontend UI:         http://localhost:4200"
    Write-Host ""
    Write-Host "Use 'docker-compose logs -f' to see running logs."
    Write-Host "Use 'docker-compose down' to stop all services."
} else {
    Write-Host "[ERROR] Failed to start services with Docker Compose." -ForegroundColor Red
}
