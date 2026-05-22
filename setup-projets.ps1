# ============================================================
#  SCRIPT DE RAPATRIEMENT & INSTALLATION - FRANCK FIDI
#  GitHub : senegal972
#  Usage  : clic-droit > "Exécuter avec PowerShell"
#           OU dans PowerShell : .\setup-projets.ps1
# ============================================================

$DossierProjets = "$HOME\Projets-Franck"
$GithubUser = "senegal972"

$Projets = @(
    "fiche-decouverte",
    "optimmo-app",
    "HomeStaging-PRO",
    "baby-essentials",
    "fidi-etude-marche",
    "manat-immo-express",
    "immo-search",
    "analyse-capacite"
)

# Création du dossier principal
New-Item -ItemType Directory -Force -Path $DossierProjets | Out-Null
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "   SETUP PROJETS FRANCK FIDI - senegal972  " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "`nDossier : $DossierProjets`n" -ForegroundColor Cyan

$succes = 0
$echecs = @()

foreach ($nom in $Projets) {
    $chemin = "$DossierProjets\$nom"

    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
    Write-Host "▶ $nom" -ForegroundColor Yellow

    # Clonage ou mise à jour
    if (Test-Path "$chemin\.git") {
        Write-Host "  ↻ Déjà cloné — mise à jour (git pull)..." -ForegroundColor DarkYellow
        git -C $chemin pull
    } else {
        Write-Host "  ⬇ Clonage..." -ForegroundColor Cyan
        git clone "https://github.com/$GithubUser/$nom.git" $chemin
    }

    # Vérification
    if (-not (Test-Path $chemin)) {
        Write-Host "  ✘ Echec (depot prive ou probleme reseau)" -ForegroundColor Red
        $echecs += $nom
        continue
    }

    # Installation des dépendances
    if (Test-Path "$chemin\package.json") {
        Write-Host "  📦 Installation des dependances (npm install)..." -ForegroundColor Cyan
        Set-Location $chemin
        npm install
        Write-Host "  ✔ Dependances installees" -ForegroundColor Green
    } else {
        Write-Host "  ℹ Pas de package.json — npm install non necessaire" -ForegroundColor DarkGray
    }

    Write-Host "  ✔ Projet pret !" -ForegroundColor Green
    $succes++
}

# Retour au dossier home
Set-Location $HOME

# Résumé
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "✔ Projets installes avec succes : $succes" -ForegroundColor Green

if ($echecs.Count -gt 0) {
    Write-Host "✘ Echecs : $($echecs -join ', ')" -ForegroundColor Red
    Write-Host "`nPour les depots prives, connectez-vous d'abord a GitHub :" -ForegroundColor Yellow
    Write-Host "  git config --global credential.helper manager" -ForegroundColor Gray
}

Write-Host "`n📁 Vos projets sont dans : $DossierProjets" -ForegroundColor Cyan
Write-Host "`nPour lancer un projet :" -ForegroundColor Cyan
Write-Host "  cd $DossierProjets\<nom-projet>" -ForegroundColor Gray
Write-Host "  npm run dev" -ForegroundColor Gray
Write-Host "`n============================================`n" -ForegroundColor Cyan
