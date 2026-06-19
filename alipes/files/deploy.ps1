# Deploy Aroma Luxury Living to Vercel
# Prerequisites: Node.js installed
# First time only: npx vercel login
# Then run: .\deploy.ps1

Set-Location $PSScriptRoot

Write-Host "Deploying from: $PWD" -ForegroundColor Cyan
Write-Host "Site root: index.html + assets/" -ForegroundColor Cyan

npx --yes vercel@latest deploy --prod

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nDeployment complete!" -ForegroundColor Green
} else {
    Write-Host "`nDeployment failed. If not logged in, run: npx vercel login" -ForegroundColor Yellow
}
