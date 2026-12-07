import type { Request, Response } from 'express';
import { citesteId, createController } from '../controllers/base.controller';
import { utilizatori } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { parseListQuery } from '../utils/listQuery';
import { utilizatorUpdateSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';
import { inregistrariListConfig, inregistrariService } from './inregistrari.routes';

// parolaHash nu se returnează niciodată în răspunsuri.
const repository = createRepository({ table: utilizatori, hidden: ['parolaHash'], search: ['nume', 'email'] });
const service = createService(repository, 'Utilizatorul nu există.');
const controller = createController(service, {
  sortable: ['id', 'nume', 'email', 'dataInregistrare'],
  defaultSort: { field: 'id', order: 'asc' },
});

const router = crudRouter(controller, {
  schema: utilizatorUpdateSchema,
  updateMethod: 'patch',
  allowCreate: false, // utilizatorii se creează la POST /auth/register (7.4)
});

/** ENDPOINT CU RELAȚIE (1-N): check-in-urile unui utilizator. */
router.get('/:id/inregistrari', async (req: Request, res: Response) => {
  const id = citesteId(req);
  await service.getById(id); // 404 dacă utilizatorul nu există
  const params = parseListQuery(req.query, inregistrariListConfig);
  params.filters.idUtilizator = id;
  res.json(await inregistrariService.list(params));
});

export default router;
