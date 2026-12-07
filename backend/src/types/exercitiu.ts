import type { exercitii } from '../db/schema';

/** Entitatea Exercitiu, derivată din tabelul din schema bazei de date. */
export type Exercitiu = typeof exercitii.$inferSelect;
