# Script PowerShell pour déployer sur GitHub et Render

Write-Host "🚀 Script de Déploiement - Plateforme d'Apprentissage IA" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host ""

# Vérifier si Git est installé
try {
    git --version | Out-Null
    Write-Host "✅ Git est installé" -ForegroundColor Green
} catch {
    Write-Host "❌ Git n'est pas installé!" -ForegroundColor Red
    Write-Host "Téléchargez Git depuis: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Puis relancez ce script." -ForegroundColor Yellow
    pause
    exit
}

Write-Host ""
Write-Host "📝 Configuration du dépôt Git..." -ForegroundColor Yellow

# Initialiser Git si nécessaire
if (-Not (Test-Path ".git")) {
    git init
    Write-Host "✅ Dépôt Git initialisé" -ForegroundColor Green
} else {
    Write-Host "✅ Dépôt Git déjà existant" -ForegroundColor Green
}

# Ajouter tous les fichiers
Write-Host ""
Write-Host "📦 Ajout des fichiers..." -ForegroundColor Yellow
git add .

# Créer un commit
$commitMessage = "Deploy: AI Learning Platform - French Version"
git commit -m $commitMessage

Write-Host "✅ Commit créé: $commitMessage" -ForegroundColor Green

# Demander le nom d'utilisateur GitHub
Write-Host ""
Write-Host "🔗 Configuration GitHub" -ForegroundColor Cyan
$githubUsername = Read-Host "Entrez votre nom d'utilisateur GitHub"

# Vérifier si remote existe déjà
$remoteExists = git remote | Select-String "origin"

if ($remoteExists) {
    Write-Host "⚠️ Remote 'origin' existe déjà. Mise à jour..." -ForegroundColor Yellow
    git remote set-url origin "https://github.com/$githubUsername/ai-learning-platform.git"
} else {
    git remote add origin "https://github.com/$githubUsername/ai-learning-platform.git"
}

# Renommer la branche en main si nécessaire
git branch -M main

Write-Host ""
Write-Host "📤 Prêt à pousser vers GitHub!" -ForegroundColor Green
Write-Host ""
Write-Host "⚠️ IMPORTANT: Créez d'abord le dépôt sur GitHub:" -ForegroundColor Yellow
Write-Host "1. Allez sur: https://github.com/new" -ForegroundColor White
Write-Host "2. Nom du dépôt: ai-learning-platform" -ForegroundColor White
Write-Host "3. NE cochez PAS 'Add README'" -ForegroundColor White
Write-Host "4. Cliquez 'Create repository'" -ForegroundColor White
Write-Host ""

$confirm = Read-Host "Avez-vous créé le dépôt sur GitHub? (o/n)"

if ($confirm -eq "o" -or $confirm -eq "O") {
    Write-Host ""
    Write-Host "🚀 Push vers GitHub..." -ForegroundColor Yellow
    
    try {
        git push -u origin main
        Write-Host ""
        Write-Host "✅ Projet poussé sur GitHub avec succès!" -ForegroundColor Green
        Write-Host ""
        Write-Host "🎉 Prochaines étapes:" -ForegroundColor Cyan
        Write-Host "1. Allez sur https://render.com" -ForegroundColor White
        Write-Host "2. Créez un compte (gratuit)" -ForegroundColor White
        Write-Host "3. Cliquez 'New +' → 'Web Service'" -ForegroundColor White
        Write-Host "4. Connectez votre dépôt GitHub" -ForegroundColor White
        Write-Host "5. Render déploiera automatiquement!" -ForegroundColor White
        Write-Host ""
        Write-Host "📖 Guide complet disponible dans: DEPLOIEMENT.md" -ForegroundColor Cyan
        
    } catch {
        Write-Host ""
        Write-Host "❌ Erreur lors du push!" -ForegroundColor Red
        Write-Host "Vérifiez que:" -ForegroundColor Yellow
        Write-Host "- Le dépôt existe sur GitHub" -ForegroundColor White
        Write-Host "- Votre nom d'utilisateur est correct" -ForegroundColor White
        Write-Host "- Vous êtes authentifié (git config)" -ForegroundColor White
    }
} else {
    Write-Host ""
    Write-Host "⏸️ Push annulé." -ForegroundColor Yellow
    Write-Host "Créez le dépôt sur GitHub puis relancez ce script." -ForegroundColor Yellow
}

Write-Host ""
pause
