# Contractul API WellSync

Clientul este aplicația mobilă Flutter (Android Emulator: `http://10.0.2.2:3000`).
Toate erorile au formatul `{ "error": { "code": "...", "message": "...", "details": [...] } }`.
Listele returnează `{ "data": [...], "meta": { "page", "limit", "total", "totalPages" } }`.

Parametri de listare (pe orice listă): `page`, `limit` (1–100), `sort`, `order` (asc/desc), `q` (căutare text) și filtrele fiecărei entități.

| Metodă | URL | Cine îl folosește | Ce returnează | Acces | Pereche |
|---|---|---|---|---|---|
| GET | /health, /health/db | dezvoltator | stare server / bază de date | public | 7.1–7.2 |
| GET | /exercitii | tab Exerciții, panou admin | listă paginată (`q`, `categorie`) | public | 7.3 |
| GET | /exercitii/:id | pagina de detaliu | un exercițiu sau 404 | public | 7.1 |
| POST / PUT / DELETE | /exercitii[/:id] | panou admin | 201 / 200 / 204 | admin | 7.2 |
| GET, POST, PUT, DELETE | /resurse[/:id] | pagina Ajutor, panou admin | resursele de ajutor (`tip`) | citire publică, scriere admin | 7.3 |
| GET | /utilizatori, /utilizatori/:id | panou admin, profil | utilizatori (fără parolă) | admin / utilizator | 7.3 |
| PATCH | /utilizatori/:id | ecranul Setări | utilizatorul modificat | utilizator | 7.3 |
| DELETE | /utilizatori/:id | panou admin | 204 | admin | 7.3 |
| GET | /utilizatori/:id/inregistrari | profil, jurnal | check-in-urile utilizatorului (relație 1-N) | utilizator | 7.3 |
| GET, POST, PUT, DELETE | /inregistrari[/:id] | tab Jurnal | check-in-uri (`idUtilizator`, `data`, `scorStare`) | utilizator | 7.3 |
| GET, POST, PUT, DELETE | /sesiuni-somn[/:id] | tab Acasă | sesiuni de somn (`idUtilizator`, `data`) | utilizator | 7.3 |
| GET, POST, PUT, DELETE | /obiceiuri[/:id] | tab Acasă | obiceiuri zilnice (`idUtilizator`, `data`) | utilizator | 7.3 |
| GET, POST, PUT, DELETE | /perioade-academice[/:id] | planificare | perioade academice (`idUtilizator`) | utilizator | 7.3 |
| GET, POST, PUT, DELETE | /insighturi[/:id] | tab Acasă | insight-uri (`idUtilizator`, `tipInsight`) | utilizator | 7.3 |
| POST | /auth/register | ecranul Înregistrare | utilizator + token (201) | public | 7.4 |
| POST | /auth/login | ecranul Login | utilizator + token | public | 7.4 |

Până la 7.4 identitatea utilizatorului se trimite explicit (`idUtilizator`); după 7.4 ea vine din token.
