import type { NextFunction, Request, Response } from 'express';
import { AppError } from '../errors/AppError';

/** Ruta inexistentă → 404 în același format JSON ca restul erorilor. */
export function routeNotFound(req: Request, res: Response) {
  res.status(404).json({
    error: { code: 'NOT_FOUND', message: `Ruta ${req.method} ${req.originalUrl} nu există.` },
  });
}

/** Extrage codul de eroare PostgreSQL (și când Drizzle îl ține în `cause`). */
function pgCode(err: unknown): string | undefined {
  const e = err as { code?: unknown; cause?: { code?: unknown } } | null;
  const code = e?.code ?? e?.cause?.code;
  return typeof code === 'string' ? code : undefined;
}

/** Handler global de erori: un singur format pentru toate răspunsurile de eroare. */
export function errorHandler(err: unknown, _req: Request, res: Response, _next: NextFunction) {
  if (err instanceof AppError) {
    return res.status(err.status).json({
      error: { code: err.code, message: err.message, ...(err.details ? { details: err.details } : {}) },
    });
  }
  // JSON invalid în corpul cererii
  if ((err as { type?: string } | null)?.type === 'entity.parse.failed') {
    return res.status(400).json({ error: { code: 'BAD_REQUEST', message: 'Corpul cererii nu este JSON valid.' } });
  }
  // PostgreSQL: 23505 = valoare unică duplicată
  if (pgCode(err) === '23505') {
    return res.status(409).json({
      error: { code: 'CONFLICT', message: 'Există deja o înregistrare cu aceeași valoare unică.' },
    });
  }
  // PostgreSQL: 23503 = cheie străină invalidă sau element folosit de alte date
  if (pgCode(err) === '23503') {
    return res.status(409).json({
      error: { code: 'CONFLICT', message: 'Operația încalcă o legătură între date (elementul referit nu există sau este folosit în altă parte).' },
    });
  }
  // PostgreSQL: 23514 = constrângere CHECK; 22xxx = valoare cu format greșit
  const cod = pgCode(err);
  if (cod === '23514' || cod?.startsWith('22')) {
    return res.status(400).json({ error: { code: 'BAD_REQUEST', message: 'Valoare invalidă pentru baza de date.' } });
  }
  // Eroare neașteptată: detaliile rămân doar în consola serverului.
  console.error(err);
  return res.status(500).json({
    error: { code: 'INTERNAL_ERROR', message: 'Eroare internă a serverului.' },
  });
}
