$Host.UI.RawUI.WindowTitle = 'GitHub Actions - windows-latest'
Clear-Host
Write-Host ''
Write-Host '                                                    GitHub Actions windows-latest runner' -ForegroundColor Cyan
Write-Host '                                                    ====================================' -ForegroundColor Cyan
$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
Write-Host ''
Write-Host "                                                    OS        : $($os.Caption)" -ForegroundColor Green
Write-Host "                                                    Version   : $($os.Version) ($($os.OSArchitecture))"
Write-Host "                                                    Hostname  : $env:COMPUTERNAME"
Write-Host "                                                    Runner    : $env:RUNNER_OS / $env:RUNNER_ARCH  image=$env:ImageOS"
Write-Host "                                                    CPU       : $($cs.NumberOfLogicalProcessors) logical processors"
Write-Host ("  RAM       : {0:N1} GB" -f ($cs.TotalPhysicalMemory / 1GB))
Write-Host ''
Write-Host '                                                    This is a real Windows desktop, driven by an agent via CLI/API.' -ForegroundColor Yellow
Write-Host ''
