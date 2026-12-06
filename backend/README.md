# WellSync — Back-end (API)

API REST pentru aplicația mobilă WellSync. Stivă: Node.js, Express 5, TypeScript.
Baza de date (PostgreSQL) și autentificarea (JWT) se adaugă la perechile 7.2–7.4.

## Pornire

```bash
cd backend
npm install
cp .env.example .env        # Windows PowerShell: Copy-Item .env.example .env
npm run dev                 # server cu repornire automată, http://localhost:3000
```

Alte comenzi: `npm run typecheck` (verificare tipuri), `npm run build` și `npm start` (rulare din `dist/`).

Din Android Emulator serverul se vede la `http://10.0.2.2:3000`.

## Variabile de mediu (`.env.example`)

| Variabilă | Rol |
|---|---|
| `PORT` | portul serverului (implicit 3000) |
| `NODE_ENV` | `development` sau `production` |
| `DATABASE_URL` | adresa PostgreSQL (folosită de la 7.2) |

`.env` nu este în Git (vezi `.gitignore`); în repository există doar `.env.example`.

## Structura pe straturi

```
src/
  routes/         URL-urile (leagă ruta de controller)
  controllers/    primesc cererea HTTP și trimit răspunsul
  services/       logica aplicației
  repositories/   accesul la date (acum array mock, din 7.2 baza de date)
  middlewares/    handler global de erori
  errors/         clasa AppError
  config/         citirea variabilelor de mediu
  types/          tipurile entităților
```

## Endpoint-uri implementate (7.1)

| Metodă | URL | Descriere | Răspunsuri |
|---|---|---|---|
| GET | /health | verificare stare | 200 `{"status":"ok"}` |
| GET | /exercitii | lista exercițiilor | 200 |
| GET | /exercitii/:id | un exercițiu | 200, 400 (id invalid), 404 |

Contractul complet (toate endpoint-urile planificate) este în `docs/API_CONTRACT.md`.
Colecția Postman este în `docs/WellSync.postman_collection.json`.

## Format uniform al erorilor

```json
{ "error": { "code": "NOT_FOUND", "message": "Exercițiul nu există." } }
```
