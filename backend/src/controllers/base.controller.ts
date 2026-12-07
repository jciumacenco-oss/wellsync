import type { Request, Response } from 'express';
import { badRequest } from '../errors/AppError';
import type { Service } from '../services/base.service';
import { parseListQuery, type ListQueryConfig } from '../utils/listQuery';

export function citesteId(req: Request, param = 'id'): number {
  const id = Number(req.params[param]);
  if (!Number.isInteger(id) || id < 1) throw badRequest('Id invalid.');
  return id;
}

/**
 * STRATUL DE CONTROLLER (generic): citește cererea HTTP, apelează serviciul,
 * alege codul de răspuns (200 / 201 / 204).
 */
export function createController(service: Service, listConfig: ListQueryConfig) {
  return {
    list: async (req: Request, res: Response) => {
      res.json(await service.list(parseListQuery(req.query, listConfig)));
    },
    getOne: async (req: Request, res: Response) => {
      res.json(await service.getById(citesteId(req)));
    },
    create: async (req: Request, res: Response) => {
      res.status(201).json(await service.create(req.body));
    },
    update: async (req: Request, res: Response) => {
      res.json(await service.update(citesteId(req), req.body));
    },
    remove: async (req: Request, res: Response) => {
      await service.remove(citesteId(req));
      res.status(204).send();
    },
  };
}

export type Controller = ReturnType<typeof createController>;
