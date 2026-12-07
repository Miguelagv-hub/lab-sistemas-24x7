param(
    [string]$BucketUrl = "http://localhost:4566/lab-sistemas-24x7-bucket",
    [string]$LogPath = ".\incidencias.log"
)

if (-not (Test-Path -Path $LogPath)) {
    Write-Warning "No se encontro el archivo de log en: $LogPath"
    exit 1
}

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$objectKey = "incidencias-$timestamp.log"
$targetUri = "$BucketUrl/$objectKey"

try {
    Invoke-RestMethod -Method Put -Uri $targetUri -InFile $LogPath -TimeoutSec 5 | Out-Null
    Write-Host "Subido correctamente a: $targetUri"
}
catch {
    Write-Warning "No se pudo subir al bucket S3 local ($targetUri): $($_.Exception.Message)"
    exit 1
}
