import type { Request, Response } from 'express';
import { unauthorized } from '../errors/AppError';
import { authRepository } from '../repositories/auth.repository';
import { authService } from '../services/auth.service';

export const authController = {
  register: async (req: Request, res: Response) => {
    res.status(201).json(await authService.register(req.body));
  },
  login: async (req: Request, res: Response) => {
    res.json(await authService.login(req.body.email, req.body.parola));
  },
  me: async (req: Request, res: Response) => {
    const utilizator = await authRepository.findPublicById(req.user!.id);
    if (!utilizator) throw unauthorized('Token invalid.');
    res.json(utilizator);
  },
};
