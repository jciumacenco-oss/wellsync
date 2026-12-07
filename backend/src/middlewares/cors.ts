import type { NextFunction, Request, Response } from 'express';

/**
 * CORS minimal: browserul (Flutter web / Chrome) rulează pe alt port decât API-ul
 * (de ex. localhost:51661 față de localhost:3000) și blochează răspunsurile fără
 * aceste antete. Aplicația mobilă nu are nevoie de ele.
 * La Laboratorul 7.4 originile permise se restrâng la cele din .env.
 */
export function cors(req: Request, res: Response, next: NextFunction) {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET,POST,PUT,PATCH,DELETE,OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
  if (req.method === 'OPTIONS') {
    res.sendStatus(204); // răspuns la „preflight”
    return;
  }
  next();
}
