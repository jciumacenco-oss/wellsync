import type { NextFunction, Request, Response } from 'express';
import type { ZodTypeAny } from 'zod';
import { AppError } from '../errors/AppError';

/**
 * Validează corpul cererii cu o schemă Zod. Date invalide → 400 cu lista
 * câmpurilor greșite; date valide → req.body devine versiunea curățată.
 */
export const validateBody = (schema: ZodTypeAny) => (req: Request, _res: Response, next: NextFunction) => {
  const rezultat = schema.safeParse(req.body ?? {});
  if (!rezultat.success) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'Datele trimise nu sunt valide.',
      rezultat.error.issues.map((i) => ({ field: i.path.join('.') || 'body', message: i.message })),
    );
  }
  req.body = rezultat.data;
  next();
};
