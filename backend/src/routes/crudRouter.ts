import { Router, type RequestHandler } from 'express';
import type { ZodTypeAny } from 'zod';
import type { Controller } from '../controllers/base.controller';
import { validateBody } from '../middlewares/validateBody';

interface Guards {
  list?: RequestHandler[];
  read?: RequestHandler[];
  create?: RequestHandler[];
  update?: RequestHandler[];
  remove?: RequestHandler[];
}

interface CrudRouterOptions {
  /** Schema pentru POST (și PUT, dacă updateSchema lipsește). */
  schema: ZodTypeAny;
  updateSchema?: ZodTypeAny;
  updateMethod?: 'put' | 'patch';
  /** false = entitatea nu se creează prin POST (ex. utilizatorii, creați prin /auth/register). */
  allowCreate?: boolean;
  /** Middleware-uri de securitate pe fiecare operație (authenticate, requireRole...). */
  guards?: Guards;
}

/** STRATUL DE RUTE (generic): leagă URL-urile de controller, cu securitate și validare. */
export function crudRouter(c: Controller, o: CrudRouterOptions) {
  const router = Router();
  const g = o.guards ?? {};
  const updateSchema = o.updateSchema ?? o.schema;

  router.get('/', ...(g.list ?? []), c.list);
  router.get('/:id', ...(g.read ?? []), c.getOne);
  if (o.allowCreate !== false) router.post('/', ...(g.create ?? []), validateBody(o.schema), c.create);
  router[o.updateMethod ?? 'put']('/:id', ...(g.update ?? []), validateBody(updateSchema), c.update);
  router.delete('/:id', ...(g.remove ?? []), c.remove);
  return router;
}
