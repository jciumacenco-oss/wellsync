import type { Request, Response } from 'express';
import { citesteId, createController } from '../controllers/base.controller';
import { utilizatori } from '../db/schema';
import { forbidden } from '../errors/AppError';
import { authenticate, esteAdmin, requireRole } from '../middlewares/auth';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { parseListQuery } from '../utils/listQuery';
import { utilizatorUpdateSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';
import { inregistrariListConfig, inregistrariService } from './inregistrari.routes';

// parolaHash nu se returnează niciodată în răspunsuri.
const repository = createRepository({ table: utilizatori, hidden: ['parolaHash'], search: ['nume', 'email'] });
const service = createService(repository, 'Utilizatorul nu există.');
const controller = createController(
  service,
  {
    sortable: ['id', 'nume', 'email', 'dataInregistrare'],
    defaultSort: { field: 'id', order: 'asc' },
  },
  { ownerField: 'id' }, // un client își vede și își modifică doar propriul cont
);

const auth = [authenticate];
const adminOnly = [authenticate, requireRole('admin')];

const router = crudRouter(controller, {
  schema: utilizatorUpdateSchema,
  updateMethod: 'patch',
  allowCreate: false, // conturile se creează la POST /auth/register
  guards: {
    list: adminOnly, // lista tuturor utilizatorilor: doar admin
    read: auth, // GET /utilizatori/:id: propriul cont sau admin
    update: auth, // PATCH /utilizatori/:id: propriul cont sau admin
    remove: adminOnly, // ștergerea conturilor: doar admin
  },
});

/** ENDPOINT CU RELAȚIE (1-N): check-in-urile unui utilizator (al lui sau, pentru admin, ale oricui). */
router.get('/:id/inregistrari', authenticate, async (req: Request, res: Response) => {
  const id = citesteId(req);
  if (!esteAdmin(req) && req.user!.id !== id) throw forbidden('Nu ai acces la această resursă.');
  await service.getById(id); // 404 dacă utilizatorul nu există
  const params = parseListQuery(req.query, inregistrariListConfig);
  params.filters.idUtilizator = id;
  res.json(await inregistrariService.list(params));
});

export default router;
