import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { env } from '../config/env';
import { AppError, conflict, unauthorized } from '../errors/AppError';
import { authRepository, type UtilizatorPublic } from '../repositories/auth.repository';

/** Hash fals, folosit când e-mailul nu există, ca timpul de răspuns să nu arate dacă un cont există. */
const HASH_FALS = bcrypt.hashSync('parola-fals-pentru-timp-constant', env.bcryptRounds);

export interface Sesiune {
  token: string;
  utilizator: UtilizatorPublic;
}

function creeazaToken(u: { id: number; rol: string }): string {
  return jwt.sign({ rol: u.rol }, env.jwtSecret, {
    algorithm: 'HS256',
    subject: String(u.id),
    expiresIn: env.jwtExpiresIn as jwt.SignOptions['expiresIn'],
  });
}

export const authService = {
  async register(date: { nume: string; email: string; parola: string }): Promise<Sesiune> {
    if (await authRepository.existaEmail(date.email)) {
      throw conflict('Există deja un cont cu acest e-mail.');
    }
    const parolaHash = await bcrypt.hash(date.parola, env.bcryptRounds); // parola în clar nu se salvează
    const utilizator = await authRepository.creeaza({ nume: date.nume, email: date.email, parolaHash });
    return { token: creeazaToken(utilizator), utilizator };
  },

  async login(email: string, parola: string): Promise<Sesiune> {
    const rand = await authRepository.findByEmailCuHash(email);
    const ok = await bcrypt.compare(parola, rand?.parolaHash ?? HASH_FALS);
    // Același mesaj pentru „e-mail inexistent” și „parolă greșită”: nu dăm indicii atacatorilor.
    if (!rand || !ok) throw unauthorized('E-mail sau parolă incorectă.');
    const utilizator = await authRepository.findPublicById(rand.id);
    if (!utilizator) throw unauthorized('E-mail sau parolă incorectă.');
    return { token: creeazaToken(utilizator), utilizator };
  },

  /** Verifică token-ul și întoarce utilizatorul CURENT din baza de date (rolul se citește de acolo). */
  async dinToken(token: string): Promise<UtilizatorPublic> {
    let id: number;
    try {
      const payload = jwt.verify(token, env.jwtSecret, { algorithms: ['HS256'] });
      id = Number(typeof payload === 'string' ? NaN : payload.sub);
    } catch (e) {
      const expirat = e instanceof jwt.TokenExpiredError;
      throw new AppError(401, 'UNAUTHORIZED', expirat ? 'Sesiunea a expirat. Autentifică-te din nou.' : 'Token invalid.');
    }
    const utilizator = Number.isInteger(id) ? await authRepository.findPublicById(id) : undefined;
    if (!utilizator) throw unauthorized('Token invalid.'); // ex. contul a fost șters între timp
    return utilizator;
  },
};
