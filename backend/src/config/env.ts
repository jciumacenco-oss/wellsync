import 'dotenv/config';

/**
 * Toată configurarea aplicației vine din variabile de mediu (.env),
 * nu din cod. Restul aplicației importă doar obiectul `env`.
 */
const port = Number(process.env.PORT ?? 3000);
if (!Number.isInteger(port) || port <= 0) {
  throw new Error('PORT trebuie să fie un număr întreg pozitiv (verifică fișierul .env).');
}

const databaseUrl = process.env.DATABASE_URL ?? '';
if (!databaseUrl) {
  throw new Error('DATABASE_URL lipsește. Copiază .env.example în .env și completează adresa bazei de date.');
}

export const env = {
  port,
  nodeEnv: process.env.NODE_ENV ?? 'development',
  databaseUrl,
};
