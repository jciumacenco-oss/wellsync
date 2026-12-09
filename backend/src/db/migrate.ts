import { migrate } from 'drizzle-orm/node-postgres/migrator';
import { db, pool } from './client';

/** Aplică fișierele SQL din folderul drizzle/ pe baza de date (npm run db:migrate). */
async function main() {
  await migrate(db, { migrationsFolder: './drizzle' });
  console.log('Migrațiile au fost aplicate.');
  await pool.end();
}

main().catch((e) => {
  console.error('Migrarea a eșuat:', e);
  process.exit(1);
});
