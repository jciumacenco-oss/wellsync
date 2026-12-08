import 'dotenv/config';

/**
 * Toată configurarea aplicației vine din variabile de mediu (.env),
 * nu din cod. Restul aplicației importă doar obiectul `env`.
 * Secretele (JWT_SECRET, parola bazei de date) nu se pun niciodată în Git.
 */
function intPozitiv(nume: string, implicit: number): number {
  const valoare = Number(process.env[nume] ?? implicit);
  if (!Number.isInteger(valoare) || valoare <= 0) {
    throw new Error(`${nume} trebuie să fie un număr întreg pozitiv (verifică fișierul .env).`);
  }
  return valoare;
}

const databaseUrl = process.env.DATABASE_URL ?? '';
if (!databaseUrl) {
  throw new Error('DATABASE_URL lipsește. Copiază .env.example în .env și completează adresa bazei de date.');
}

const jwtSecret = process.env.JWT_SECRET ?? '';
if (jwtSecret.length < 32) {
  throw new Error(
    'JWT_SECRET lipsește sau e prea scurt (minim 32 de caractere). Generează unul cu: ' +
      'node -e "console.log(require(\'crypto\').randomBytes(48).toString(\'hex\'))"',
  );
}

export const env = {
  port: intPozitiv('PORT', 3000),
  nodeEnv: process.env.NODE_ENV ?? 'development',
  databaseUrl,
  jwtSecret,
  /** Cât timp e valid un token (format jsonwebtoken: 15m, 2h, 7d). */
  jwtExpiresIn: process.env.JWT_EXPIRES_IN ?? '2h',
  /** Costul bcrypt: cu cât e mai mare, cu atât hash-ul e mai greu de spart (și mai lent). */
  bcryptRounds: intPozitiv('BCRYPT_ROUNDS', 10),
  /** Limitarea încercărilor eșuate de login: LOGIN_MAX_ATTEMPTS în LOGIN_WINDOW_MINUTES, per adresă IP. */
  loginMaxAttempts: intPozitiv('LOGIN_MAX_ATTEMPTS', 5),
  loginWindowMinutes: intPozitiv('LOGIN_WINDOW_MINUTES', 15),
  /** Originile permise de CORS, separate prin virgulă. Gol sau * = oricare (doar în dezvoltare). */
  corsOrigins: (process.env.CORS_ORIGINS ?? '*').split(',').map((s) => s.trim()).filter(Boolean),
};
