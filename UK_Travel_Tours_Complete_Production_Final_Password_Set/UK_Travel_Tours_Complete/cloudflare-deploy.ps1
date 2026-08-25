$ErrorActionPreference = 'Stop'
Write-Host 'UK Travel & Tours — Cloudflare Deployment Helper' -ForegroundColor Yellow
Write-Host ''
Write-Host '1) Login:' -ForegroundColor Cyan
Write-Host '   npx wrangler login'
Write-Host '2) Create D1:' -ForegroundColor Cyan
Write-Host '   cd backend'
Write-Host '   npx wrangler d1 create uktt-crm'
Write-Host '3) Put returned database_id into backend/wrangler.toml'
Write-Host '4) Apply schema:' -ForegroundColor Cyan
Write-Host '   npx wrangler d1 execute uktt-crm --file=./schema.sql --remote'
Write-Host '5) Deploy Worker:' -ForegroundColor Cyan
Write-Host '   npx wrangler deploy'
Write-Host '6) Set assets/config.js API_BASE to your Worker URL'
Write-Host '7) Deploy static site from the package root:' -ForegroundColor Cyan
Write-Host '   npx wrangler pages deploy . --project-name uktt-travel-tours'
