import { drizzle } from 'drizzle-orm/node-postgres';
import { Pool } from 'pg';
import { env } from '../config/env';
import * as schema from './schema';

/** Un singur pool de conexiuni, folosit de toate repository-urile. */
export const pool = new Pool({ connectionString: env.databaseUrl });
export const db = drizzle(pool, { schema });
