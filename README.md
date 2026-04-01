# Secondhand Heart (Toys Auction)

Monorepo:
- `backend/` Laravel (REST API + MySQL)
- `frontend/` React + Bootstrap (SPA)

Extended documentation lives in a local-only `docs/` folder (not tracked in git).

## Prerequisites
- PHP + Composer
- Node.js + npm
- MySQL

## Backend (Laravel)

From `backend/`:

```bash
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan serve
```

API default URL: `http://127.0.0.1:8000`

## Frontend (React)

From `frontend/`:

```bash
npm install
npm run dev
```

Frontend default URL: `http://localhost:5173` (Vite may pick another port if busy.)

Optional environment variable (frontend):
- `VITE_API_BASE_URL` (defaults to `http://127.0.0.1:8000`)
