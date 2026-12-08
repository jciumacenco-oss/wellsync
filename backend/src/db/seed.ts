import bcrypt from 'bcryptjs';
import { sql } from 'drizzle-orm';
import { env } from '../config/env';
import { db, pool } from './client';
import {
  exercitii, inregistrariStare, insighturiCorelatie, obiceiuriZilnice, perioadeAcademice,
  resurseAjutor, sesiuniSomn, utilizatori,
} from './schema';

/**
 * Date de test. Scriptul poate fi rulat de mai multe ori: întâi golește tabelele
 * (TRUNCATE ... RESTART IDENTITY), apoi le reumple, deci nu dublează datele.
 * Atenție: șterge datele existente, de aceea se folosește doar în dezvoltare.
 */
const PAROLA_CLIENT = 'Client#2026';
const PAROLA_ADMIN = 'Admin#2026';

async function main() {
  await db.transaction(async (tx) => {
    await tx.execute(sql`TRUNCATE TABLE
      inregistrari_stare, sesiuni_somn, obiceiuri_zilnice, perioade_academice,
      insighturi_corelatie, exercitii, resurse_ajutor, utilizatori
      RESTART IDENTITY CASCADE`);

    // Conturi de DEMO (parole cunoscute, doar pentru dezvoltare). În baza de date ajunge doar hash-ul bcrypt.
    const hashClient = await bcrypt.hash(PAROLA_CLIENT, env.bcryptRounds);
    const hashAdmin = await bcrypt.hash(PAROLA_ADMIN, env.bcryptRounds);
    await tx.insert(utilizatori).values([
      { nume: 'Evgheni Ciumacenco', email: 'evgheni@wellsync.test', parolaHash: hashClient, varsta: 21, oraCulcareImplicita: '23:00', oraTrezireImplicita: '07:00', notificariActivate: true },
      { nume: 'Maria Popescu', email: 'maria@wellsync.test', parolaHash: hashClient },
      { nume: 'Andrei Rusu', email: 'andrei@wellsync.test', parolaHash: hashClient, varsta: 22 },
      { nume: 'Elena Munteanu', email: 'elena@wellsync.test', parolaHash: hashClient },
      { nume: 'Ion Cebotari', email: 'ion@wellsync.test', parolaHash: hashClient, varsta: 20 },
      { nume: 'Ana Lungu', email: 'ana@wellsync.test', parolaHash: hashClient },
      { nume: 'Vlad Ceban', email: 'vlad@wellsync.test', parolaHash: hashClient, varsta: 23 },
      { nume: 'Administrator WellSync', email: 'admin@wellsync.test', parolaHash: hashAdmin, rol: 'admin' },
    ]);

    await tx.insert(inregistrariStare).values([
      { idUtilizator: 1, data: '2026-12-04', scorStare: 4, notaText: 'Am dormit bine și am terminat laboratorul la timp.', scorSentiment: 0.72 },
      { idUtilizator: 1, data: '2026-12-03', scorStare: 2, notaText: 'Zi grea, multe de recuperat înainte de sesiune.', scorSentiment: -0.45 },
      { idUtilizator: 1, data: '2026-12-02', scorStare: 3 },
      { idUtilizator: 1, data: '2026-12-01', scorStare: 5, notaText: 'Plimbare lungă și o discuție plăcută cu colegii.', scorSentiment: 0.91 },
      { idUtilizator: 1, data: '2026-11-30', scorStare: 1, notaText: 'M-am culcat foarte târziu și m-am simțit epuizat toată ziua.', scorSentiment: -0.83 },
      { idUtilizator: 1, data: '2026-11-29', scorStare: 4, notaText: 'Weekend liniștit, mi-am revenit.', scorSentiment: 0.58 },
      { idUtilizator: 2, data: '2026-12-04', scorStare: 3, notaText: 'O zi obișnuită.' },
      { idUtilizator: 2, data: '2026-12-03', scorStare: 5, notaText: 'Am avut un examen bun.' },
    ]);

    await tx.insert(sesiuniSomn).values([
      { idUtilizator: 1, data: '2026-12-05', oraIntrare: '23:10', oraIesire: '06:50', durataOre: 7.7 },
      { idUtilizator: 1, data: '2026-12-04', oraIntrare: '00:30', oraIesire: '07:00', durataOre: 6.5 },
      { idUtilizator: 2, data: '2026-12-05', oraIntrare: '23:00', oraIesire: '07:30', durataOre: 8.5 },
    ]);

    await tx.insert(obiceiuriZilnice).values([
      { idUtilizator: 1, data: '2026-12-05', pasi: 6240, minuteActivitate: 48, timpTelefonOre: 3.2, pahareApa: 5, interactiuneSociala: 'mediu', wellbeingScore: 72 },
      { idUtilizator: 1, data: '2026-12-04', pasi: 8100, minuteActivitate: 60, timpTelefonOre: 2.5, pahareApa: 7, interactiuneSociala: 'mult', wellbeingScore: 80 },
      { idUtilizator: 2, data: '2026-12-05', pasi: 4300, minuteActivitate: 20, timpTelefonOre: 5.1, pahareApa: 3, interactiuneSociala: 'putin', wellbeingScore: 55 },
    ]);

    await tx.insert(perioadeAcademice).values([
      { idUtilizator: 1, nume: 'Sesiunea de iarnă 2027', dataInceput: '2027-01-15', dataSfarsit: '2027-02-05' },
      { idUtilizator: 1, nume: 'Semestrul I 2026', dataInceput: '2026-09-01', dataSfarsit: '2027-01-14' },
    ]);

    await tx.insert(insighturiCorelatie).values([
      { idUtilizator: 1, dataGenerare: '2026-12-05', tipInsight: 'somn-stare', textInsight: 'Exemplu: în zilele în care dormi peste 7 ore, starea ta tinde să fie mai bună.' },
      { idUtilizator: 1, dataGenerare: '2026-12-05', tipInsight: 'activitate-stare', textInsight: 'Exemplu: zilele cu peste 6000 de pași au scoruri de stare mai ridicate.' },
    ]);

    await tx.insert(exercitii).values([
      { titlu: 'Respirație 4-7-8', descriere: 'Inspiră pe nas 4 secunde, ține aerul 7 secunde, expiră lent pe gură 8 secunde. Repetă de 4 ori, într-un ritm confortabil.', durataMinute: 5, categorie: 'Respirație' },
      { titlu: 'Respirație pătrată', descriere: 'Inspiră 4 secunde, ține 4, expiră 4, ține 4. Imaginează-ți că urmărești laturile unui pătrat.', durataMinute: 4, categorie: 'Respirație' },
      { titlu: 'Scanare corporală', descriere: 'Mută atenția lent de la picioare spre cap, observând fiecare zonă a corpului fără să o judeci.', durataMinute: 10, categorie: 'Mindfulness' },
      { titlu: 'Mindfulness de 5 minute', descriere: 'Stai confortabil și observă senzațiile, sunetele și gândurile care apar, fără a încerca să le schimbi.', durataMinute: 5, categorie: 'Mindfulness' },
      { titlu: 'Plimbare conștientă', descriere: 'Mergi în ritm lent și observă pașii, respirația și mediul din jur. Lasă telefonul în buzunar.', durataMinute: 15, categorie: 'Mișcare' },
      { titlu: 'Întinderi ușoare', descriere: 'Câteva întinderi blânde pentru gât, umeri și spate, pentru a elibera tensiunea acumulată la birou.', durataMinute: 8, categorie: 'Mișcare' },
      { titlu: 'Relaxare musculară progresivă', descriere: 'Încordează câte un grup de mușchi timp de câteva secunde, apoi relaxează-l complet, de la picioare spre față.', durataMinute: 12, categorie: 'Relaxare' },
      { titlu: 'Jurnal de recunoștință', descriere: 'Notează trei lucruri mărunte pentru care ești recunoscător azi.', durataMinute: 6, categorie: 'Scriere' },
    ]);

    // Contactele sunt exemple; doar 112 este real. De înlocuit cu servicii reale, verificate.
    await tx.insert(resurseAjutor).values([
      { titlu: 'Urgențe', descriere: 'Dacă ești în pericol imediat sau cineva e în pericol.', tip: 'urgenta', contact: '112' },
      { titlu: 'Linie de sprijin emoțional (exemplu)', descriere: 'Discuție confidențială cu un consilier. Număr de completat și verificat.', tip: 'telefon', contact: 'de completat' },
      { titlu: 'Consiliere psihologică universitară (exemplu)', descriere: 'Serviciu de consiliere pentru studenți. Date de contact de completat.', tip: 'consiliere', contact: 'de completat' },
      { titlu: 'Articole despre somn și stres (exemplu)', descriere: 'Materiale informative generale. Legătură de completat.', tip: 'articol', contact: 'de completat' },
    ]);
  });

  console.log('Seed finalizat: 8 utilizatori (7 clienți + 1 admin; parole demo în README), 8 exerciții, 4 resurse și date de test pentru celelalte entități.');
  await pool.end();
}

main().catch((e) => {
  console.error('Seed eșuat:', e);
  process.exit(1);
});
