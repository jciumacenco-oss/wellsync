import type { Request, Response } from 'express';
import { badRequest, forbidden, unauthorized } from '../errors/AppError';
import { esteAdmin } from '../middlewares/auth';
import type { Service } from '../services/base.service';
import { parseListQuery, type ListQueryConfig } from '../utils/listQuery';

export function citesteId(req: Request, param = 'id'): number {
  const id = Number(req.params[param]);
  if (!Number.isInteger(id) || id < 1) throw badRequest('Id invalid.');
  return id;
}

interface ControllerOptions {
  /**
   * Câmpul care arată CUI aparține un element ('idUtilizator', sau 'id' pentru utilizatori).
   * Dacă e setat, un client obișnuit lucrează doar cu elementele lui; adminul cu toate.
   */
  ownerField?: string;
}

/**
 * STRATUL DE CONTROLLER (generic): citește cererea HTTP, apelează serviciul,
 * alege codul de răspuns (200 / 201 / 204) și aplică regula de proprietate (403).
 */
export function createController(service: Service, listConfig: ListQueryConfig, options: ControllerOptions = {}) {
  const owner = options.ownerField;
  // La 'id' (utilizatori) nu rescriem câmpul la scriere; la 'idUtilizator' îl forțăm la id-ul curent.
  const forteazaProprietar = owner !== undefined && owner !== 'id';

  /** Clientul poate accesa doar elementele lui (altfel 403). Elementul inexistent dă 404. */
  async function verificaAcces(req: Request, id: number) {
    if (!owner || esteAdmin(req)) return;
    if (!req.user) throw unauthorized();
    const element = await service.getById(id);
    if (element[owner] !== req.user.id) throw forbidden('Nu ai acces la această resursă.');
  }

  return {
    list: async (req: Request, res: Response) => {
      const params = parseListQuery(req.query, listConfig);
      if (forteazaProprietar && !esteAdmin(req)) {
        params.filters[owner!] = req.user!.id; // clientul vede doar datele lui, indiferent de ?idUtilizator=
      }
      res.json(await service.list(params));
    },
    getOne: async (req: Request, res: Response) => {
      const id = citesteId(req);
      await verificaAcces(req, id);
      res.json(await service.getById(id));
    },
    create: async (req: Request, res: Response) => {
      if (forteazaProprietar && !esteAdmin(req)) req.body[owner!] = req.user!.id;
      res.status(201).json(await service.create(req.body));
    },
    update: async (req: Request, res: Response) => {
      const id = citesteId(req);
      await verificaAcces(req, id);
      if (forteazaProprietar && !esteAdmin(req)) req.body[owner!] = req.user!.id;
      res.json(await service.update(id, req.body));
    },
    remove: async (req: Request, res: Response) => {
      const id = citesteId(req);
      await verificaAcces(req, id);
      await service.remove(id);
      res.status(204).send();
    },
  };
}

export type Controller = ReturnType<typeof createController>;
