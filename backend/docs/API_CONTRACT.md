# Contractul API WellSync

Clientul este aplicația mobilă Flutter (Android Emulator: `http://10.0.2.2:3000`).
Toate erorile au formatul `{ "error": { "code": "...", "message": "...", "details": [...] } }`.
Listele returnează `{ "data": [...], "meta": { "page", "limit", "total", "totalPages" } }`.
Parametri de listare (pe orice listă): `page`, `limit` (1–100), `sort`, `order` (asc/desc), `q` (căutare text) și filtrele fiecărei entități.

## Autentificare

Rutele protejate cer antetul `Authorization: Bearer <token>`. Token-ul (JWT, HS256) se obține din `/auth/login`
sau `/auth/register` și expiră (implicit 2 ore). Rolul (`client` / `admin`) se citește din baza de date la fiecare cerere.

| Cod | Când |
|---|---|
| 401 `UNAUTHORIZED` | token lipsă, invalid sau expirat; e-mail/parolă greșite la login |
| 403 `FORBIDDEN` | autentificat, dar fără drept (rol insuficient sau resursa altui utilizator) |
| 429 `TOO_MANY_REQUESTS` | prea multe încercări eșuate de login (implicit 5 în 15 minute, per IP) |

## Endpoint-uri

Coloana **Acces**: *public* = fără token; *autentificat* = orice utilizator logat; *proprietar sau admin* =
clientul vede/modifică doar datele lui, adminul pe ale tuturor; *admin* = doar rolul `admin`.

| Metodă | URL | Cine îl folosește | Ce returnează | Acces |
|---|---|---|---|---|
| GET | /health, /health/db | dezvoltator | stare server / bază de date | public |
| POST | /auth/register | ecranul Înregistrare | `{ token, utilizator }` (201); contul nou e mereu `client` | public |
| POST | /auth/login | ecranul Login | `{ token, utilizator }` (200) | public (limitat) |
| GET | /auth/me | pornirea aplicației | utilizatorul curent | autentificat |
| GET | /exercitii, /exercitii/:id | tab Exerciții | listă paginată (`q`, `categorie`) / un exercițiu sau 404 | public |
| POST / PUT / DELETE | /exercitii[/:id] | panou admin | 201 / 200 / 204 | admin |
| GET | /resurse[/:id] | pagina Ajutor | resursele de ajutor (`tip`) | public |
| POST / PUT / DELETE | /resurse[/:id] | panou admin | 201 / 200 / 204 | admin |
| GET | /utilizatori | panou admin | utilizatori, fără parolă | admin |
| GET, PATCH | /utilizatori/:id | profil, Setări | utilizatorul (fără parolă) | proprietar sau admin |
| DELETE | /utilizatori/:id | panou admin | 204 | admin |
| GET | /utilizatori/:id/inregistrari | profil | check-in-urile utilizatorului (relație 1-N) | proprietar sau admin |
| GET, POST, PUT, DELETE | /inregistrari[/:id] | tab Jurnal | check-in-uri (`idUtilizator`, `data`, `scorStare`) | proprietar sau admin |
| GET, POST, PUT, DELETE | /sesiuni-somn[/:id] | tab Acasă | sesiuni de somn (`idUtilizator`, `data`) | proprietar sau admin |
| GET, POST, PUT, DELETE | /obiceiuri[/:id] | tab Acasă | obiceiuri zilnice (`idUtilizator`, `data`) | proprietar sau admin |
| GET, POST, PUT, DELETE | /perioade-academice[/:id] | planificare | perioade academice (`idUtilizator`) | proprietar sau admin |
| GET, POST, PUT, DELETE | /insighturi[/:id] | tab Acasă | insight-uri (`idUtilizator`, `tipInsight`) | proprietar sau admin |

Reguli de proprietate pentru un client: pe liste vede doar elementele lui (`?idUtilizator=` al altcuiva e ignorat);
la creare `idUtilizator` se forțează la id-ul lui; elementul altcuiva dă 403 (inexistent: 404).

## Exemple

`POST /auth/login` cu `{ "email": "evgheni@wellsync.test", "parola": "Client#2026" }` →
`200 { "token": "eyJ...", "utilizator": { "id": 1, "nume": "...", "email": "...", "rol": "client", ... } }`

Fără token: `GET /inregistrari` → `401 { "error": { "code": "UNAUTHORIZED", "message": "Autentificare necesară." } }`

Client pe o rută de admin: `POST /exercitii` → `403 { "error": { "code": "FORBIDDEN", "message": "Această acțiune cere rol de administrator." } }`
