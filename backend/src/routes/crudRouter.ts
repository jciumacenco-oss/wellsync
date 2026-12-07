import { Router, type RequestHandler } from 'express';
import type { ZodTypeAny } from 'zod';
import type { Controller } from '../controllers/base.controller';
import { validateBody } from '../middlewares/validateBody';

interface CrudRouterOptions {
  /** Schema pentru POST (și PUT, dacă updateSchema lipsește). */
  schema: ZodTypeAny;
  updateSchema?: ZodTypeAny;
  updateMethod?: 'put' | 'patch';
  /** false = entitatea nu se creează prin POST (ex. utilizatorii, creați prin /auth/register la 7.4). */
  allowCreate?: boolean;
  /** Middleware-uri pentru rutele de scriere (la 7.4: autentificare + rol de admin). */
  writeGuards?: RequestHandler[];
}

/** STRATUL DE RUTE (generic): leagă URL-urile de controller, cu validare pe POST/PUT/PATCH. */
export function crudRouter(c: Controller, o: CrudRouterOptions) {
  const router = Router();
  const guards = o.writeGuards ?? [];
  const updateSchema = o.updateSchema ?? o.schema;

  router.get('/', c.list);
  router.get('/:id', c.getOne);
  if (o.allowCreate !== false) router.post('/', ...guards, validateBody(o.schema), c.create);
  router[o.updateMethod ?? 'put']('/:id', ...guards, validateBody(updateSchema), c.update);
  router.delete('/:id', ...guards, c.remove);
  return router;
}
