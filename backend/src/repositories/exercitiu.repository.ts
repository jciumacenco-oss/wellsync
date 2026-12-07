import { eq } from 'drizzle-orm';
import { db } from '../db/client';
import { exercitii } from '../db/schema';
import type { ExercitiuInput } from '../validation/exercitiu.schema';

/**
 * STRATUL DE ACCES LA DATE: singurul loc care știe de baza de date.
 * La 7.1 aici era un array mock; acum sunt interogări PostgreSQL.
 * Rutele, controllerele și serviciile nu s-au schimbat (decât să devină async).
 */
export const findAll = () => db.select().from(exercitii).orderBy(exercitii.id);

export async function findById(id: number) {
  const [rand] = await db.select().from(exercitii).where(eq(exercitii.id, id));
  return rand;
}

export async function create(data: ExercitiuInput) {
  const [rand] = await db.insert(exercitii).values(data).returning();
  return rand;
}

export async function update(id: number, data: ExercitiuInput) {
  const [rand] = await db.update(exercitii).set(data).where(eq(exercitii.id, id)).returning();
  return rand;
}

/** Returnează true dacă a existat și a fost șters. */
export async function remove(id: number): Promise<boolean> {
  const sterse = await db.delete(exercitii).where(eq(exercitii.id, id)).returning({ id: exercitii.id });
  return sterse.length > 0;
}
