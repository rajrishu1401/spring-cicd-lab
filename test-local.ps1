# Stage 2: Local Docker Testing Script
# Run this in PowerShell

Write-Host "`n=== Stage 2: Local Docker Testing ===" -ForegroundColor Cyan

# Step 1: Build Docker image (if not already built)
Write-Host "`n[1/5] Building Docker image..." -ForegroundColor Yellow
docker build -t order-service:local .

# Step 2: Stop and remove any existing container
Write-Host "`n[2/5] Cleaning up old containers..." -ForegroundColor Yellow
docker rm -f test-order 2>$null

# Step 3: Run container
Write-Host "`n[3/5] Starting container..." -ForegroundColor Yellow
docker run -d --name test-order -p 8080:8080 -e APP_VERSION=1.0.0-local order-service:local

# Step 4: Wait for startup
Write-Host "`n[4/5] Waiting for application to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# Step 5: Test endpoint
Write-Host "`n[5/5] Testing endpoint..." -ForegroundColor Yellow
curl http://localhost:8080/api/v1/status

Write-Host "`n=== Security Check ===" -ForegroundColor Cyan
Write-Host "Checking if container runs as non-root user..." -ForegroundColor Yellow
docker exec test-order whoami

Write-Host "`n=== Health Check ===" -ForegroundColor Cyan
curl http://localhost:8080/healthz

Write-Host "`n`n=== SCREENSHOTS TO TAKE ===" -ForegroundColor Green
Write-Host "Screenshot 1: Docker build output (scroll up)" -ForegroundColor White
Write-Host "Screenshot 2: 'docker exec test-order whoami' output showing 'appuser'" -ForegroundColor White
Write-Host "Screenshot 3: curl output showing JSON response" -ForegroundColor White

Write-Host "`n=== Next Steps ===" -ForegroundColor Cyan
Write-Host "1. Take the 3 screenshots mentioned above" -ForegroundColor White
Write-Host "2. Run: docker rm -f test-order  (to cleanup)" -ForegroundColor White
Write-Host "3. Continue with Stage 3: Push to GitHub" -ForegroundColor White

Write-Host "`nPress any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
