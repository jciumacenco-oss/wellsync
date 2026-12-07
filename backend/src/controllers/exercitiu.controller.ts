import type { Request, Response } from 'express';
import { badRequest } from '../errors/AppError';
import * as exercitiuService from '../services/exercitiu.service';

/** STRATUL DE CONTROLLER: citește cererea HTTP, apelează serviciul, trimite răspunsul. */
function citesteId(req: Request): number {
  const id = Number(req.params.id);
  if (!Number.isInteger(id) || id < 1) throw badRequest('Id invalid.');
  return id;
}

export async function listExercitii(_req: Request, res: Response) {
  res.json(await exercitiuService.list());
}

export async function getExercitiu(req: Request, res: Response) {
  res.json(await exercitiuService.getById(citesteId(req)));
}

export async function createExercitiu(req: Request, res: Response) {
  const creat = await exercitiuService.create(req.body);
  res.status(201).json(creat);
}

export async function updateExercitiu(req: Request, res: Response) {
  res.json(await exercitiuService.update(citesteId(req), req.body));
}

export async function deleteExercitiu(req: Request, res: Response) {
  await exercitiuService.remove(citesteId(req));
  res.status(204).send();
}
