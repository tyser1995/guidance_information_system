# run_web.ps1 - Start the GIS Flutter web dev server (PowerShell)
# Priority: port 80 -> port 8080 -> dynamic (OS-assigned)
# Usage: .\run_web.ps1 [extra flutter args]

param([Parameter(ValueFromRemainingArguments)][string[]]$ExtraArgs)

function Test-PortFree {
    param([int]$Port)
    try {
        $listener = [System.Net.Sockets.TcpListener]::new(
            [System.Net.IPAddress]::Any, $Port)
        $listener.Start()
        $listener.Stop()
        return $true
    }
    catch {
        return $false
    }
}

$PreferredPorts = @(80, 8080)
$SelectedPort = $null

foreach ($port in $PreferredPorts) {
    if (Test-PortFree -Port $port) {
        $SelectedPort = $port
        break
    }
    else {
        Write-Host "Port $port is already in use - skipping." -ForegroundColor Yellow
    }
}

if ($null -ne $SelectedPort) {
    Write-Host "Starting GIS web server on port $SelectedPort ..." -ForegroundColor Cyan
    & flutter run -d chrome --web-port=$SelectedPort @ExtraArgs
}
else {
    Write-Host "Ports 80 and 8080 are both in use - using a dynamic port." -ForegroundColor Yellow
    & flutter run -d chrome @ExtraArgs
}
