param([string]$Target = 'gestock-auth')
$ErrorActionPreference = 'Stop'
if (Test-Path $Target) { throw 'Destination déjà existante' }
composer create-project laravel/laravel $Target '^13.0'
if ($LASTEXITCODE -ne 0) { throw 'Composer a échoué' }
Get-ChildItem (Join-Path $PSScriptRoot 'overlay') | Copy-Item -Destination $Target -Recurse -Force
Push-Location $Target
try { php artisan optimize:clear; php artisan route:list } finally { Pop-Location }
