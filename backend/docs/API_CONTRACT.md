# Contractul API WellSync

Clientul este aplicația mobilă Flutter (Android Emulator: `http://10.0.2.2:3000`).
Toate erorile au formatul `{ "error": { "code": "...", "message": "..." } }`.

| Metodă | URL | Cine îl folosește | Ce returnează | Acces | Pereche |
|---|---|---|---|---|---|
| GET | /health | dezvoltator / monitorizare | `{"status":"ok"}` | public | 7.1 |
| GET | /health/db | dezvoltator | stare conexiune bază de date | public | 7.2 |
| GET | /exercitii | aplicația (tab Exerciții) | lista exercițiilor | public | 7.1 |
| GET | /exercitii/:id | aplicația (pagina de detaliu) | un exercițiu sau 404 | public | 7.1 |
| POST | /exercitii | panou admin | exercițiul creat (201) | admin | 7.2 |
| PUT | /exercitii/:id | panou admin | exercițiul modificat | admin | 7.2 |
| DELETE | /exercitii/:id | panou admin | 204 fără corp | admin | 7.2 |
| GET | /resurse | pagina Ajutor | lista resurselor de ajutor | public | 7.3 |
| GET | /inregistrari | tab Jurnal | check-in-urile utilizatorului | utilizator | 7.3 |
| POST | /inregistrari | formular „Check-in nou” | check-in-ul creat (201) | utilizator | 7.3 |
| GET | /inregistrari/:id | pagina de detaliu check-in | un check-in sau 404 | utilizator | 7.3 |
| GET | /utilizatori | panou admin | lista utilizatorilor | admin | 7.3 |
| DELETE | /utilizatori/:id | panou admin | 204 | admin | 7.3 |
| POST | /auth/register | ecranul Înregistrare | utilizator + token (201) | public | 7.4 |
| POST | /auth/login | ecranul Login | utilizator + token | public | 7.4 |
