$ErrorActionPreference = "Stop"

# Run this script from any location. It serves the repository's root folder.
$ProjectDir = $PSScriptRoot
if (-not $ProjectDir) { $ProjectDir = (Get-Location).Path }

Write-Host "CIRS project folder: $ProjectDir" -ForegroundColor Cyan

# Check required commands.
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw "Docker is not installed or is not available in PATH. Install Docker Desktop first."
}
if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
    throw "Node.js/npm is not installed or npm is not available in PATH. Install Node.js LTS first."
}
if (-not (Test-Path (Join-Path $ProjectDir "index.html"))) {
    throw "index.html was not found in $ProjectDir. Keep setup_demo.ps1 beside index.html."
}

# Confirm that the Docker engine is running.
docker info *> $null
if ($LASTEXITCODE -ne 0) {
    throw "Docker is installed but its engine is not running. Start Docker Desktop and rerun this script."
}

# Start or create LibreTranslate.
$existingContainer = docker ps -a --filter "name=^/libretranslate$" --format "{{.Names}}"
if ($existingContainer -contains "libretranslate") {
    $runningContainer = docker ps --filter "name=^/libretranslate$" --format "{{.Names}}"
    if ($runningContainer -contains "libretranslate") {
        Write-Host "LibreTranslate is already running." -ForegroundColor Green
    } else {
        Write-Host "Starting existing LibreTranslate container..." -ForegroundColor Yellow
        docker start libretranslate | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Could not start the existing LibreTranslate container." }
    }
} else {
    Write-Host "Downloading and starting LibreTranslate (first run may take a while)..." -ForegroundColor Yellow
    docker run -d --name libretranslate --restart unless-stopped -p 5000:5000 libretranslate/libretranslate
    if ($LASTEXITCODE -ne 0) { throw "Could not create the LibreTranslate container. Check whether port 5000 is already in use." }
}

# Start a local static web server. npx downloads http-server when needed;
# no global npm installation or package.json is required.
Write-Host "Starting the CIRS web server at http://localhost:8080 ..." -ForegroundColor Yellow
$serverCommand = 'npx --yes http-server -c-1 . -p 8080'
Start-Process -FilePath "cmd.exe" -ArgumentList "/c", $serverCommand -WorkingDirectory $ProjectDir

Start-Sleep -Seconds 2
Write-Host ""
Write-Host "CIRS is ready:" -ForegroundColor Green
Write-Host "  Application:     http://localhost:8080/index.html"
Write-Host "  LibreTranslate:  http://localhost:5000"
Write-Host ""
Write-Host "To stop LibreTranslate, run: docker stop libretranslate"
Write-Host "To stop the web server, close its command window."
Write-Host "Note: the app is a demo prototype; do not enter real confidential data." -ForegroundColor Yellow
