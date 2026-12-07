import { and, asc, desc, eq, getTableColumns, ilike, or, sql, type SQL } from 'drizzle-orm';
import type { AnyPgColumn, PgTable } from 'drizzle-orm/pg-core';
import { db } from '../db/client';
import type { ListParams } from '../utils/listQuery';

export interface RepositoryConfig {
  table: PgTable;
  /** Coloane care nu se returnează niciodată (ex. parola_hash). */
  hidden?: string[];
  /** Coloane în care caută parametrul ?q= */
  search?: string[];
}

export interface Page<T> {
  data: T[];
  meta: { page: number; limit: number; total: number; totalPages: number };
}

const escapeLike = (s: string) => s.replace(/[\\%_]/g, (c) => `\\${c}`);

/**
 * STRATUL DE ACCES LA DATE (generic): operațiile SQL de bază pentru orice tabel.
 * Fiecare entitate primește propriul repository prin createRepository(config).
 */
export function createRepository<T = Record<string, unknown>>(config: RepositoryConfig) {
  // Drizzle are tipuri foarte stricte pe tabel; aici lucrăm generic, deci folosim any controlat.
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const d = db as any;
  const all = getTableColumns(config.table) as Record<string, AnyPgColumn>;
  const hidden = new Set(config.hidden ?? []);
  const visible = Object.fromEntries(Object.entries(all).filter(([name]) => !hidden.has(name)));
  const idColumn = all.id;

  return {
    async findPage(p: ListParams): Promise<Page<T>> {
      const conditions: SQL[] = [];
      for (const [name, value] of Object.entries(p.filters)) conditions.push(eq(all[name], value));
      if (p.q && config.search?.length) {
        const like = `%${escapeLike(p.q)}%`;
        const orCond = or(...config.search.map((c) => ilike(all[c], like)));
        if (orCond) conditions.push(orCond);
      }
      const where = conditions.length ? and(...conditions) : undefined;
      const dir = p.order === 'asc' ? asc : desc;

      const data: T[] = await d
        .select(visible)
        .from(config.table)
        .where(where)
        .orderBy(...(p.sort === 'id' ? [dir(idColumn)] : [dir(all[p.sort]), dir(idColumn)]))
        .limit(p.limit)
        .offset((p.page - 1) * p.limit);

      const [{ total }] = await d.select({ total: sql<number>`count(*)::int` }).from(config.table).where(where);
      return { data, meta: { page: p.page, limit: p.limit, total, totalPages: Math.max(1, Math.ceil(total / p.limit)) } };
    },

    async findById(id: number): Promise<T | undefined> {
      const [row] = await d.select(visible).from(config.table).where(eq(idColumn, id));
      return row;
    },

    async create(values: unknown): Promise<T> {
      const [row] = await d.insert(config.table).values(values).returning(visible);
      return row;
    },

    async update(id: number, values: unknown): Promise<T | undefined> {
      const [row] = await d.update(config.table).set(values).where(eq(idColumn, id)).returning(visible);
      return row;
    },

    /** true dacă înregistrarea a existat și a fost ștearsă. */
    async remove(id: number): Promise<boolean> {
      const sterse = await d.delete(config.table).where(eq(idColumn, id)).returning({ id: idColumn });
      return sterse.length > 0;
    },
  };
}

export type Repository<T = Record<string, unknown>> = ReturnType<typeof createRepository<T>>;
