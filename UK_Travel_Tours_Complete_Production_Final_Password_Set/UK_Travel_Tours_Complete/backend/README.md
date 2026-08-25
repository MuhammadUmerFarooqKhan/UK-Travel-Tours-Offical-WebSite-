# UK Travel & Tours — Cloudflare Production Backend

This backend is designed for Cloudflare Workers + D1.

## Current modules
- Secure admin login with PBKDF2-SHA256 password hashing
- Server-side hashed sessions
- Public website lead capture
- Lead search/filter/update
- Quotation creation with line items
- Invoice creation with line items
- Audit log tables

Cloudflare's current Wrangler flow supports `npx wrangler d1 create`, `npx wrangler d1 execute --file ... --remote`, and `npx wrangler deploy`. D1 is available as a managed serverless SQL database for Workers. citeturn483301search2turn483301search3turn483301search7turn483301search12

## 1. Login to Cloudflare

```bash
npx wrangler login
```

## 2. Create the D1 database

```bash
cd backend
npx wrangler d1 create uktt-crm
```

Copy the returned `database_id` into `wrangler.toml`. Cloudflare documents this database-creation flow and the binding/UUID output. citeturn483301search2

## 3. Apply the schema

```bash
npx wrangler d1 execute uktt-crm --file=./schema.sql --remote
```

Wrangler supports executing a SQL file against a remote D1 database with `d1 execute --file ... --remote`. citeturn483301search7

## 4. Create the first admin

From `backend/`:

```bash
npx wrangler d1 execute uktt-crm --file=./seed-admin.sql --remote
```

The script prints the hashed admin record. Insert those values into `users` through your D1 SQL workflow.

## 5. Set allowed website origin

Replace `APP_ORIGIN = "*"` in `wrangler.toml` with your real website origin after deployment, for example:

```toml
APP_ORIGIN = "https://www.yourdomain.com"
```

## 6. Deploy the Worker

```bash
npx wrangler deploy
```

Wrangler's current Worker deployment command is `npx wrangler deploy`. citeturn483301search3turn483301search4

## 7. Connect the website + CRM

Edit:

`assets/config.js`

Set:

```js
window.UKTT_CONFIG = {
  API_BASE: 'https://YOUR-WORKER.workers.dev',
  COMPANY_NAME: 'UK Travel & Tours',
  CURRENCY: 'PKR'
};
```

## 8. Deploy the static website

Cloudflare Pages supports static HTML sites. The current Wrangler Pages command is:

```bash
npx wrangler pages deploy . --project-name uktt-travel-tours
```

Run it from `UK_Travel_Tours_Complete/`. citeturn483301search6turn483301search9

## Important production hardening
- Use a strong unique admin password.
- Replace the wildcard CORS origin.
- Add rate limiting / bot protection to public lead capture.
- Review Privacy Policy / Terms before publishing.
- Replace placeholder testimonials with real approved reviews.
- Replace `example`/placeholder canonical domain values with the real domain.
- Add your real Facebook and Instagram URLs.
