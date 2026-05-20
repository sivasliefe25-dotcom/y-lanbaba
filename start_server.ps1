# CyberSnake PWA Server Launcher

# 1. Copy the PWA icon from the brain folder to the game folder
$src = "C:\Users\Siv(ass)\.gemini\antigravity\brain\d809d9b7-73bc-4728-8bbb-9c3f3800d44b\cyber_snake_icon_1779252457914.png"
$dst = "C:\Users\Siv(ass)\.gemini\antigravity\scratch\cyber-snake\icon.png"

if (Test-Path $src) {
    Copy-Item -Path $src -Destination $dst -Force
    Write-Host "SUCCESS: Game icon copied to $dst" -ForegroundColor Green
} else {
    Write-Host "WARNING: Source icon not found at $src" -ForegroundColor Yellow
}

# 2. Retrieve local IP address
$ipAddresses = Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notlike "127.*" -and $_.IPAddress -notlike "169.254.*" -and $_.InterfaceAlias -notlike "*Loopback*" }
$ip = $ipAddresses[0].IPAddress

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host " CYBERSNAKE LOKAL YAYIN SUNUCUSU" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "1. iPhone'unuzun bilgisayarla AYNI Wi-Fi ağında olduğundan emin olun."
Write-Host "2. iPhone Safari tarayıcısından şu adrese gidin:"
Write-Host "   http://$($ip):8080" -ForegroundColor Green -BackgroundColor Black
Write-Host "3. Safari alt menüsünden 'Ana Ekrana Ekle' seçeneğini seçin."
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# 3. Start web server
cd "C:\Users\Siv(ass)\.gemini\antigravity\scratch\cyber-snake"

# Try Python server, fallback to npx serve if not installed
if (Get-Command "python" -ErrorAction SilentlyContinue) {
    python -m http.server 8080
} else {
    Write-Host "Python not found. Trying npx..." -ForegroundColor Yellow
    npx -y serve -l 8080
}
