@echo off
 echo UK Travel & Tours - Cloudflare Deployment Helper
 echo.
 echo 1) npx wrangler login
 echo 2) cd backend
 echo 3) npx wrangler d1 create uktt-crm
 echo 4) Put returned database_id into backend\wrangler.toml
 echo 5) npx wrangler d1 execute uktt-crm --file=./schema.sql --remote
 echo 6) npx wrangler deploy
 echo 7) Set assets\config.js API_BASE to your Worker URL
 echo 8) From package root: npx wrangler pages deploy . --project-name uktt-travel-tours
 pause
