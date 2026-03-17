$images = @(
    @{ Path = "infrastructure/config-server"; Name = "config-server" },
    @{ Path = "infrastructure/eureka-server"; Name = "eureka-server" },
    @{ Path = "services/user-service"; Name = "user-service" },
    @{ Path = "services/notification-service"; Name = "notification-service" },
    @{ Path = "services/employee-management-service"; Name = "employee-management-service" },
    @{ Path = "services/leave-service"; Name = "leave-service" },
    @{ Path = "services/performance-service"; Name = "performance-service" },
    @{ Path = "services/reporting-service"; Name = "reporting-service" },
    @{ Path = "infrastructure/api-gateway"; Name = "api-gateway" },
    @{ Path = "frontend/revworkforce-ui"; Name = "revworkforce-ui" }
)

$username = "sujithanunna"

foreach ($image in $images) {
    Write-Host "Building image: $($image.Name)..." -ForegroundColor Cyan
    docker build -t "$username/$($image.Name):latest" "$($PSScriptRoot)/$($image.Path)"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to build image: $($image.Name)"
        exit $LASTEXITCODE
    }
}

Write-Host "All images built successfully!" -ForegroundColor Green
