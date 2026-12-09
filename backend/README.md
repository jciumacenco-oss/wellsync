# WellSync — Back-end (API)

API REST pentru aplicația mobilă WellSync. Stivă: Node.js, Express 5, TypeScript,
PostgreSQL, Drizzle ORM (schema și migrațiile), Zod (validare).
Autentificare cu parole hash-uite (bcrypt), token JWT, roluri `client` / `admin`.

## Pornire

Cerințe: Node.js (LTS) și PostgreSQL instalat local, cu o bază de date goală numită `wellsync`.

```bash
cd backend
npm install
cp .env.example .env        # Windows PowerShell: Copy-Item .env.example .env
# editează .env: parola PostgreSQL în DATABASE_URL și un JWT_SECRET propriu (vezi mai jos)
npm run db:migrate          # creează tabelele (aplică migrațiile din drizzle/)
npm run db:seed             # umple baza cu date de test
npm run dev                 # server cu repornire automată, http://localhost:3000
```

Verificare rapidă: `http://localhost:3000/health` și `http://localhost:3000/health/db`.
Din Android Emulator serverul se vede la `http://10.0.2.2:3000`.

## Comenzi

| Comandă | Ce face |
|---|---|
| `npm run dev` | pornește serverul în dezvoltare |
| `npm run typecheck` | verifică tipurile TypeScript |
| `npm run build` / `npm start` | compilează în `dist/` și rulează |
| `npm run db:generate` | generează o migrație SQL nouă din `src/db/schema.ts` |
| `npm run db:migrate` | aplică migrațiile pe baza de date |
| `npm run db:seed` | golește tabelele și le reumple cu date de test (se poate rula de oricâte ori) |
| `npm run db:studio` | deschide Drizzle Studio (client vizual pentru baza de date) |

## Variabile de mediu (`.env.example`)

| Variabilă | Rol |
|---|---|
| `PORT` | portul serverului (implicit 3000) |
| `NODE_ENV` | `development` sau `production` |
| `DATABASE_URL` | adresa PostgreSQL: `postgresql://utilizator:parola@localhost:5432/wellsync` |
| `JWT_SECRET` | secretul de semnare a token-urilor, minim 32 de caractere; serverul nu pornește fără el |
| `JWT_EXPIRES_IN` | valabilitatea token-ului (implicit `2h`) |
| `BCRYPT_ROUNDS` | costul hash-ului de parolă (implicit 10) |
| `LOGIN_MAX_ATTEMPTS`, `LOGIN_WINDOW_MINUTES` | limita de încercări eșuate de login (implicit 5 în 15 minute) |
| `CORS_ORIGINS` | originile permise pentru browser, separate prin virgulă (`*` = oricare, doar în dezvoltare) |

Generarea unui `JWT_SECRET`: `node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"`

`.env` nu este în Git (vezi `.gitignore`); în repository există doar `.env.example`.

## Baza de date

Schema este în `src/db/schema.ts` (cele 8 entități din Laboratorul 3). Migrațiile SQL sunt în `drizzle/`
și se aplică pe o bază goală cu `npm run db:migrate`. Tabelele nu se modifică manual: orice schimbare
se face în `schema.ts`, apoi `npm run db:generate` și `npm run db:migrate`.

| Entitate (tabel) | Atribute principale | Relații |
|---|---|---|
| Utilizator (`utilizatori`) | id, nume, email (unic), parola_hash, varsta, ora_culcare/trezire, notificari_activate, data_inregistrare, rol (`client`/`admin`) | 1-N cu înregistrări, somn, obiceiuri, perioade, insight-uri |
| InregistrareStare (`inregistrari_stare`) | id, id_utilizator, data, scor_stare (1-5), nota_text, scor_sentiment | N-1 cu Utilizator (FK) |
| SesiuneSomn (`sesiuni_somn`) | id, id_utilizator, data, ora_intrare, ora_iesire, durata_ore | N-1 cu Utilizator (FK) |
| ObiceiZilnic (`obiceiuri_zilnice`) | id, id_utilizator, data, pasi, minute_activitate, timp_telefon_ore, pahare_apa, interactiune_sociala, wellbeing_score | N-1 cu Utilizator (FK) |
| PerioadaAcademica (`perioade_academice`) | id, id_utilizator, nume, data_inceput, data_sfarsit | N-1 cu Utilizator (FK) |
| InsightCorelatie (`insighturi_corelatie`) | id, id_utilizator, data_generare, tip_insight, text_insight | N-1 cu Utilizator (FK) |
| Exercitiu (`exercitii`) — entitatea principală | id, titlu (unic), descriere, durata_minute, categorie | fără FK (conținut comun) |
| ResursaAjutor (`resurse_ajutor`) | id, titlu, descriere, tip, contact | fără FK (conținut comun) |

Cheile străine au `ON DELETE CASCADE`: ștergerea unui utilizator șterge și datele lui.

## Structura pe straturi

```
src/
  routes/         URL-urile; crudRouter.ts + un fișier pe entitate
  controllers/    primesc cererea HTTP și trimit răspunsul (base.controller.ts)
  services/       logica aplicației (base.service.ts: 404 pentru element inexistent)
  repositories/   acces la date (base.repository.ts: SQL generic pentru orice tabel)
  db/             schema, conexiunea, migrarea și seed-ul
  validation/     schemele Zod pentru datele de intrare
  middlewares/    autentificare și roluri (auth.ts), limitare login, CORS, validare, handler de erori
  errors/         clasa AppError
  config/         citirea variabilelor de mediu
  utils/          citirea parametrilor de listare (paginare, sortare, filtre)
```

## Endpoint-uri implementate

Toate cele 8 entități au CRUD. Detalii complete în `docs/API_CONTRACT.md`.

| Resursă | Endpoint-uri | Note |
|---|---|---|
| Exerciții | `GET/POST /exercitii`, `GET/PUT/DELETE /exercitii/:id` | filtru `categorie`, căutare `q` |
| Resurse de ajutor | `GET/POST /resurse`, `GET/PUT/DELETE /resurse/:id` | filtru `tip` |
| Utilizatori | `GET /utilizatori`, `GET/PATCH/DELETE /utilizatori/:id` | fără parolă în răspuns; conturile se creează la `/auth/register` |
| **Autentificare** | `POST /auth/register`, `POST /auth/login`, `GET /auth/me` | token JWT; vezi secțiunea de mai jos |
| Check-in-uri | `GET/POST /inregistrari`, `GET/PUT/DELETE /inregistrari/:id` | filtre `idUtilizator`, `data`, `scorStare` |
| Somn | `/sesiuni-somn` | filtre `idUtilizator`, `data` |
| Obiceiuri zilnice | `/obiceiuri` | filtre `idUtilizator`, `data` |
| Perioade academice | `/perioade-academice` | filtru `idUtilizator` |
| Insight-uri | `/insighturi` | filtre `idUtilizator`, `tipInsight` |
| **Relație** | `GET /utilizatori/:id/inregistrari` | check-in-urile unui utilizator (1-N) |
| Stare | `GET /health`, `GET /health/db` | |

### Listare: paginare, sortare, filtrare, căutare

`GET /exercitii?page=1&limit=5&sort=titlu&order=asc&q=respir&categorie=Respirație`

```json
{ "data": [ ... ], "meta": { "page": 1, "limit": 5, "total": 8, "totalPages": 2 } }
```
`limit` poate fi 1–100 (implicit 10). Un `sort` care nu e în lista permisă dă 400.

### Reguli de validare (exemple, `src/validation/`)

| Câmp | Regulă | Mesaj de eroare |
|---|---|---|
| exercițiu.titlu | text, 3–150 caractere | Titlul trebuie să aibă cel puțin 3 caractere. |
| exercițiu.durataMinute | întreg, 1–120 | Durata trebuie să fie între 1 și 120 de minute. |
| check-in.scorStare | întreg, 1–5 | Scorul de stare trebuie să fie între 1 și 5. |
| check-in.data | AAAA-LL-ZZ, dată reală | Data nu este o dată validă. |
| perioadă.dataSfarsit | nu înaintea datei de început | Data de sfârșit nu poate fi înaintea celei de început. |
| utilizator (PATCH) | cel puțin un câmp | Trimite cel puțin un câmp de modificat. |

| auth.parola (înregistrare) | 8–72 caractere, literă mare, literă mică și cifră | Parola trebuie să conțină cel puțin o cifră. |
| auth.email | format valid, unic | Există deja un cont cu acest e-mail. (409) |

## Format uniform al erorilor

```json
{ "error": { "code": "VALIDATION_ERROR", "message": "Datele trimise nu sunt valide.",
             "details": [ { "field": "titlu", "message": "Titlul trebuie să aibă cel puțin 3 caractere." } ] } }
```
Coduri: 400 (date invalide / parametri invalizi / JSON invalid / id invalid), 404 (inexistent), 409 (valoare unică duplicată sau legătură invalidă între date), 500 (eroare internă, fără detalii tehnice).

## Autentificare, roluri și securitate (7.4)

**Fluxul.** `POST /auth/register` creează un cont (mereu cu rolul `client`) și întoarce `{ token, utilizator }`.
`POST /auth/login` verifică parola și întoarce același lucru. Clientul trimite apoi `Authorization: Bearer <token>`
pe rutele protejate. `GET /auth/me` întoarce utilizatorul curent (folosit la pornirea aplicației).

**Parolele** nu se salvează niciodată în clar: se salvează hash-ul bcrypt (cu sare, cost din `BCRYPT_ROUNDS`).
La login, mesajul este același pentru „e-mail inexistent” și „parolă greșită”, ca să nu se poată afla ce conturi există.

**Token-ul JWT** este semnat cu `JWT_SECRET` (HS256, algoritmul e fixat la verificare), conține id-ul și rolul și expiră
după `JWT_EXPIRES_IN`. La fiecare cerere utilizatorul și rolul se citesc din baza de date: un cont șters sau retrogradat
își pierde accesul imediat, chiar dacă token-ul nu a expirat.

**Coduri:** 401 = lipsește/este invalid/a expirat token-ul (sau parolă greșită la login); 403 = ești autentificat,
dar nu ai dreptul; 429 = prea multe încercări eșuate de login.

| Rută | Cine are acces |
|---|---|
| `GET /exercitii`, `GET /resurse`, `/auth/register`, `/auth/login`, `/health` | oricine |
| `POST/PUT/DELETE /exercitii`, `/resurse` | doar `admin` |
| `GET /utilizatori`, `DELETE /utilizatori/:id` | doar `admin` |
| `GET/PATCH /utilizatori/:id`, `/utilizatori/:id/inregistrari` | contul propriu sau `admin` |
| `/inregistrari`, `/sesiuni-somn`, `/obiceiuri`, `/perioade-academice`, `/insighturi` | autentificat; clientul vede și modifică doar datele lui |

**Limitarea login-ului:** după `LOGIN_MAX_ATTEMPTS` încercări eșuate în `LOGIN_WINDOW_MINUTES`, adresa IP primește 429.
Contorul e în memorie: repornirea serverului îl resetează.

**Conturi de demo** (create de `npm run db:seed`, doar pentru dezvoltare):

| Rol | E-mail | Parolă |
|---|---|---|
| client | `evgheni@wellsync.test` (și maria, andrei, elena, ion, ana, vlad la `@wellsync.test`) | `Client#2026` |
| admin | `admin@wellsync.test` | `Admin#2026` |

**Secretele** (`JWT_SECRET`, parola bazei de date) sunt doar în `.env`, care nu intră în Git; în repository e `.env.example`
cu valori de exemplu. Nu folosi parolele de demo în producție.
