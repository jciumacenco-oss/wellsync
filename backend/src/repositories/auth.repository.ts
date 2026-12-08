import { eq, getTableColumns } from 'drizzle-orm';
import { db } from '../db/client';
import { utilizatori } from '../db/schema';

/** Coloanele publice ale unui utilizator: parolaHash nu iese din acest strat decât la login. */
const { parolaHash: _ascuns, ...coloanePublice } = getTableColumns(utilizatori);

export type UtilizatorPublic = {
  id: number;
  nume: string;
  email: string;
  varsta: number | null;
  oraCulcareImplicita: string | null;
  oraTrezireImplicita: string | null;
  notificariActivate: boolean;
  dataInregistrare: Date;
  rol: string;
};

export const authRepository = {
  /** Cu hash-ul parolei: folosit DOAR la verificarea parolei din login. */
  async findByEmailCuHash(email: string) {
    const [rand] = await db.select().from(utilizatori).where(eq(utilizatori.email, email)).limit(1);
    return rand;
  },

  async findPublicById(id: number): Promise<UtilizatorPublic | undefined> {
    const [rand] = await db.select(coloanePublice).from(utilizatori).where(eq(utilizatori.id, id)).limit(1);
    return rand;
  },

  async existaEmail(email: string): Promise<boolean> {
    const [rand] = await db.select({ id: utilizatori.id }).from(utilizatori).where(eq(utilizatori.email, email)).limit(1);
    return Boolean(rand);
  },

  async creeaza(date: { nume: string; email: string; parolaHash: string }): Promise<UtilizatorPublic> {
    const [rand] = await db.insert(utilizatori).values({ ...date, rol: 'client' }).returning(coloanePublice);
    return rand;
  },
};
