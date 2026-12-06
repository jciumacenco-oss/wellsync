import type { Request, Response } from 'express';
import { badRequest } from '../errors/AppError';
import * as exercitiuService from '../services/exercitiu.service';

/** STRATUL DE CONTROLLER: citește cererea HTTP, apelează serviciul, trimite răspunsul. */
export function listExercitii(_req: Request, res: Response) {
  res.json(exercitiuService.list());
}

export function getExercitiu(req: Request, res: Response) {
  const id = Number(req.params.id);
  if (!Number.isInteger(id) || id < 1) throw badRequest('Id invalid.');
  res.json(exercitiuService.getById(id));
}
