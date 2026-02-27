Write-Host "=== Configuration du fond d'écran et des PDF ==="

# Chemins

$PDF1Source = "$PSScriptRoot\Guide.pdf"
$PDF2Source = "$PSScriptRoot\Procedure.pdf"

$PublicDesktop = "C:\Users\Public\Desktop"

# 4. Copier PDF sur bureau public (pour tous les utilisateurs)
if (Test-Path $PDF1Source) {
    Copy-Item $PDF1Source "$PublicDesktop\Guide.pdf" -Force
    Write-Host "Guide.pdf copié"
}

if (Test-Path $PDF2Source) {
    Copy-Item $PDF2Source "$PublicDesktop\Procedure.pdf" -Force
    Write-Host "Procedure.pdf copié"
}

Write-Host "=== Configuration terminée ==="
