# Script para cambiar entre ambientes de forma sencilla
# Uso: 
#   .\scripts\switch-env.ps1 development
#   .\scripts\switch-env.ps1 production
#   .\scripts\switch-env.ps1 staging

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet('development', 'production', 'staging')]
    [string]$Environment
)

$projectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$envFile = ".env.$Environment"
$targetFile = ".env"

$sourcePath = Join-Path $projectRoot $envFile
$targetPath = Join-Path $projectRoot $targetFile

if (Test-Path $sourcePath) {
    Copy-Item -Path $sourcePath -Destination $targetPath -Force
    Write-Host "✅ Ambiente cambiado a: $Environment" -ForegroundColor Green
    Write-Host "📄 Archivo copiado: $envFile -> .env" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "🚀 Puedes ejecutar la app con:" -ForegroundColor Yellow
    Write-Host "   flutter run" -ForegroundColor White
} else {
    Write-Host "❌ Error: El archivo $envFile no existe" -ForegroundColor Red
    Write-Host "💡 Crea el archivo primero o usa .env.example como plantilla" -ForegroundColor Yellow
    exit 1
}
