# DarkEden v670 - Port Connectivity Test Script (Windows PowerShell)
# Tests connectivity from Windows to WSL Docker containers

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "DarkEden v670 - Port Connectivity Test" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Get WSL IP
Write-Host "Getting WSL IP address..." -ForegroundColor Yellow
$wslIP = (wsl hostname -I).Trim().Split()[0]
Write-Host "WSL IP: $wslIP" -ForegroundColor Green
Write-Host ""

# Test ports
$ports = @(
    @{Name="Login Server (TCP)"; Port=9999; Protocol="TCP"},
    @{Name="Login Server (UDP)"; Port=9999; Protocol="UDP"},
    @{Name="Game Server (TCP)"; Port=9998; Protocol="TCP"},
    @{Name="Game Server (UDP)"; Port=9997; Protocol="UDP"},
    @{Name="Shared Server (TCP)"; Port=9977; Protocol="TCP"}
)

Write-Host "Testing ports..." -ForegroundColor Yellow
Write-Host ""

foreach ($portInfo in $ports) {
    $port = $portInfo.Port
    $name = $portInfo.Name
    $protocol = $portInfo.Protocol
    
    Write-Host "Testing $name ($protocol) on $wslIP`:$port..." -NoNewline
    
    if ($protocol -eq "UDP") {
        # UDP is harder to test, just check if port is open
        $result = Test-NetConnection -ComputerName $wslIP -Port $port -InformationLevel Quiet -WarningAction SilentlyContinue 2>$null
        if ($result) {
            Write-Host " [OK]" -ForegroundColor Green
        } else {
            Write-Host " [UDP - Cannot verify with Test-NetConnection]" -ForegroundColor Yellow
        }
    } else {
        try {
            $result = Test-NetConnection -ComputerName $wslIP -Port $port -InformationLevel Quiet -WarningAction SilentlyContinue
            if ($result) {
                Write-Host " [OK - Port is open]" -ForegroundColor Green
            } else {
                Write-Host " [FAILED - Port is closed or filtered]" -ForegroundColor Red
            }
        } catch {
            Write-Host " [ERROR - $($_.Exception.Message)]" -ForegroundColor Red
        }
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Client Connection Information:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Login Server: $wslIP`:9999 (TCP/UDP)" -ForegroundColor White
Write-Host "Game Server:  $wslIP`:9998 (TCP)" -ForegroundColor White
Write-Host "Game Server:  $wslIP`:9997 (UDP)" -ForegroundColor White
Write-Host "Shared Server: $wslIP`:9977 (TCP)" -ForegroundColor White
Write-Host ""
Write-Host "Note: If ports show as closed, check:" -ForegroundColor Yellow
Write-Host "  1. Windows Firewall rules" -ForegroundColor Yellow
Write-Host "  2. WSL IP address (may change on restart)" -ForegroundColor Yellow
Write-Host "  3. Docker containers are running: docker compose ps" -ForegroundColor Yellow
Write-Host ""

