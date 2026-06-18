# SaeediMzila Build Script
Write-Host "Building Python Backend..." -ForegroundColor Cyan
cd engine
pip install pyinstaller
pyinstaller --onefile --windowed main.py
cd ..

Write-Host "Copying Python executable to App..." -ForegroundColor Cyan
if (!(Test-Path -Path "app\resources")) {
    New-Item -ItemType Directory -Force -Path "app\resources"
}
Copy-Item "engine\dist\main.exe" -Destination "app\resources\engine.exe" -Force

Write-Host "Building Electron App Installer..." -ForegroundColor Cyan
cd app
npm run build
npx electron-builder --win
cd ..

Write-Host "Build complete! Check app/dist for the installer." -ForegroundColor Green
