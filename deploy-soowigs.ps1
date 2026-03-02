# ============================================
# 🌸 SOOWIGS - Script de déploiement GitHub
# PowerShell pour macOS
# ============================================

Write-Host ""
Write-Host "🌸 Déploiement Soowigs → github.com/Soniadia03/soni" -ForegroundColor Magenta
Write-Host "============================================" -ForegroundColor DarkGray
Write-Host ""

# ── ÉTAPE 1 : Vérifier Git
Write-Host "📦 Vérification de Git..." -ForegroundColor Cyan
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git n'est pas installé." -ForegroundColor Red
    Write-Host "➡️  Installe-le avec : brew install git" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Git trouvé : $(git --version)" -ForegroundColor Green

# ── ÉTAPE 2 : Demander le chemin du ZIP
Write-Host ""
Write-Host "📁 Où as-tu dézippé le fichier soowigs-nextjs.zip ?" -ForegroundColor Cyan
Write-Host "   (Appuie sur Entrée pour utiliser le Bureau)" -ForegroundColor DarkGray
$zipPath = Read-Host "Chemin"

if ([string]::IsNullOrWhiteSpace($zipPath)) {
    $zipPath = "$HOME/Desktop/soowigs"
}

# Vérifier que le dossier existe
if (-not (Test-Path $zipPath)) {
    Write-Host ""
    Write-Host "❌ Dossier introuvable : $zipPath" -ForegroundColor Red
    Write-Host "➡️  Vérifie que tu as bien dézippé soowigs-nextjs.zip" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Dossier trouvé : $zipPath" -ForegroundColor Green

# ── ÉTAPE 3 : Cloner le repo GitHub
Write-Host ""
Write-Host "🔗 Clonage du repo github.com/Soniadia03/soni..." -ForegroundColor Cyan

$tempDir = "$HOME/Desktop/soni-deploy"

if (Test-Path $tempDir) {
    Remove-Item $tempDir -Recurse -Force
}

git clone https://github.com/Soniadia03/soni.git $tempDir

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Erreur lors du clonage. Vérifie ta connexion internet et ton accès GitHub." -ForegroundColor Red
    exit 1
}
Write-Host "✅ Repo cloné avec succès !" -ForegroundColor Green

# ── ÉTAPE 4 : Copier les fichiers du projet
Write-Host ""
Write-Host "📂 Copie des fichiers du projet..." -ForegroundColor Cyan

Copy-Item -Path "$zipPath/*" -Destination $tempDir -Recurse -Force

Write-Host "✅ Fichiers copiés !" -ForegroundColor Green

# ── ÉTAPE 5 : Git add + commit + push
Write-Host ""
Write-Host "⬆️  Envoi vers GitHub..." -ForegroundColor Cyan

Set-Location $tempDir

git add -A
git commit -m "🌸 Soowigs - Site Next.js complet (perruques mèches Dakar)"
git push origin main

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "❌ Erreur lors du push." -ForegroundColor Red
    Write-Host "➡️  Essaie de te connecter à GitHub avec :" -ForegroundColor Yellow
    Write-Host "    gh auth login" -ForegroundColor White
    Write-Host "   Ou configure ton token : git remote set-url origin https://TON_TOKEN@github.com/Soniadia03/soni.git" -ForegroundColor White
    exit 1
}

# ── SUCCÈS !
Write-Host ""
Write-Host "============================================" -ForegroundColor DarkGray
Write-Host "✅ DÉPLOIEMENT RÉUSSI !" -ForegroundColor Green
Write-Host ""
Write-Host "🌍 Ton site est maintenant sur GitHub :" -ForegroundColor Cyan
Write-Host "   https://github.com/Soniadia03/soni" -ForegroundColor White
Write-Host ""
Write-Host "⚡ Vercel va redéployer automatiquement en ~1 minute !" -ForegroundColor Magenta
Write-Host ""
Write-Host "🔧 N'oublie pas de remplacer 221XXXXXXXX" -ForegroundColor Yellow
Write-Host "   par ton vrai numéro WhatsApp dans :" -ForegroundColor Yellow
Write-Host "   src/components/OrderModal.tsx" -ForegroundColor White
Write-Host "   src/app/page.tsx" -ForegroundColor White
Write-Host "============================================" -ForegroundColor DarkGray
