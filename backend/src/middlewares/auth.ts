import type { NextFunction, Request, Response } from 'express';
import { forbidden, unauthorized } from '../errors/AppError';
import { authService } from '../services/auth.service';

export type Rol = 'client' | 'admin';

export interface UtilizatorAutentificat {
  id: number;
  rol: Rol;
}

declare global {
  // eslint-disable-next-line @typescript-eslint/no-namespace
  namespace Express {
    interface Request {
      user?: UtilizatorAutentificat;
    }
  }
}

/** 401 dacă lipsește sau e invalid antetul `Authorization: Bearer <token>`. */
export async function authenticate(req: Request, _res: Response, next: NextFunction) {
  const antet = req.headers.authorization ?? '';
  const [schema, token] = antet.split(' ');
  if (schema !== 'Bearer' || !token) throw unauthorized();
  const u = await authService.dinToken(token);
  req.user = { id: u.id, rol: u.rol as Rol };
  next();
}

/** 403 dacă utilizatorul autentificat nu are rolul cerut. Se folosește DUPĂ authenticate. */
export const requireRole = (...roluri: Rol[]) => (req: Request, _res: Response, next: NextFunction) => {
  if (!req.user) throw unauthorized();
  if (!roluri.includes(req.user.rol)) throw forbidden('Această acțiune cere rol de administrator.');
  next();
};

export const esteAdmin = (req: Request) => req.user?.rol === 'admin';
