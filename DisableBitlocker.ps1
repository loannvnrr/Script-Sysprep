# 1. On lance le déchiffrement
manage-bde -off C:

# 2. Boucle de surveillance
Write-Host "Vérification de l'état du chiffrement..."

do {
    $waiting = $false
    $status = manage-bde -status C:
    
    foreach ($line in $status) {
        # Gère FR "Pourcentage chiffré" ET EN "Percentage Encrypted"
        if ($line -match "Pourcentage chiffr|Percentage Encrypt") {
            Write-Host "Ligne détectée : $line"
            # Extrait le nombre (gère virgule FR et point EN)
            if ($line -match "(\d+)[\.,]?\d*\s*%") {
                $pourcentage = [int]$matches[1]
                Write-Host "Déchiffrement en cours : $pourcentage% restant..."
                if ($pourcentage -gt 0) {
                    $waiting = $true
                    Start-Sleep -Seconds 10
                }
            }
        }
    }
} while ($waiting)

Write-Host "BitLocker est OFF. Passage à la suite."