import type { NextFunction, Request, Response } from 'express';
import { AppError } from '../errors/AppError';

/** Ruta inexistentă → 404 în același format JSON ca restul erorilor. */
export function routeNotFound(req: Request, res: Response) {
  res.status(404).json({
    error: { code: 'NOT_FOUND', message: `Ruta ${req.method} ${req.originalUrl} nu există.` },
  });
}

/** Handler global de erori: un singur format pentru toate răspunsurile de eroare. */
export function errorHandler(err: unknown, _req: Request, res: Response, _next: NextFunction) {
  if (err instanceof AppError) {
    return res.status(err.status).json({ error: { code: err.code, message: err.message } });
  }
  // Eroare neașteptată: detaliile rămân doar în consola serverului.
  console.error(err);
  return res.status(500).json({
    error: { code: 'INTERNAL_ERROR', message: 'Eroare internă a serverului.' },
  });
}
