import type { NextFunction, Request, Response } from 'express';
import { env } from '../config/env';

/**
 * CORS: browserul (Flutter web / Chrome) rulează pe alt port decât API-ul și blochează
 * răspunsurile fără aceste antete. Aplicația mobilă nu are nevoie de ele.
 * Originile permise vin din .env (CORS_ORIGINS); `*` înseamnă „oricare”, doar pentru dezvoltare.
 */
export function cors(req: Request, res: Response, next: NextFunction) {
  const origin = req.headers.origin;
  if (env.corsOrigins.includes('*')) {
    res.setHeader('Access-Control-Allow-Origin', '*');
  } else if (origin && env.corsOrigins.includes(origin)) {
    res.setHeader('Access-Control-Allow-Origin', origin);
    res.setHeader('Vary', 'Origin');
  }
  res.setHeader('Access-Control-Allow-Methods', 'GET,POST,PUT,PATCH,DELETE,OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
  if (req.method === 'OPTIONS') {
    res.sendStatus(204); // răspuns la „preflight”
    return;
  }
  next();
}
