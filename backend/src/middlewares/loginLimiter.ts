import rateLimit from 'express-rate-limit';
import { env } from '../config/env';
import { AppError } from '../errors/AppError';

/**
 * Limitează încercările EȘUATE de login: după LOGIN_MAX_ATTEMPTS greșeli în fereastra de timp,
 * adresa IP primește 429 până expiră fereastra. Login-urile reușite nu se numără.
 * Contorul e în memorie (se resetează la repornirea serverului), suficient pentru acest proiect.
 */
export const loginLimiter = rateLimit({
  windowMs: env.loginWindowMinutes * 60 * 1000,
  limit: env.loginMaxAttempts,
  skipSuccessfulRequests: true,
  standardHeaders: 'draft-7',
  legacyHeaders: false,
  handler: (_req, _res, next) => {
    next(
      new AppError(
        429,
        'TOO_MANY_REQUESTS',
        `Prea multe încercări eșuate. Încearcă din nou peste ${env.loginWindowMinutes} minute.`,
      ),
    );
  },
});
