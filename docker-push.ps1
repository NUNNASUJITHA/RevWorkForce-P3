$images = @(
    "config-server",
    "eureka-server",
    "user-service",
    "notification-service",
    "employee-management-service",
    "leave-service",
    "performance-service",
    "reporting-service",
    "api-gateway",
    "revworkforce-ui"
)

$username = "sujithanunna"

foreach ($image in $images) {
    Write-Host "Pushing image: $image..." -ForegroundColor Cyan
    docker push "$username/$image:latest"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to push image: $image"
        exit $LASTEXITCODE
    }
}

Write-Host "All images pushed successfully!" -ForegroundColor Green
