import { createController } from '../controllers/base.controller';
import { resurseAjutor } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { resursaSchema } from '../validation/entities.schema';
import { authenticate, requireRole } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: resurseAjutor, search: ['titlu', 'descriere'] });
const service = createService(repository, 'Resursa nu există.');
const controller = createController(service, {
  sortable: ['id', 'titlu', 'tip'],
  defaultSort: { field: 'id', order: 'asc' },
  filters: { tip: 'string' },
});

// Citirea e publică (conținut comun); crearea, modificarea și ștergerea cer rol de administrator.
const adminOnly = [authenticate, requireRole('admin')];
export default crudRouter(controller, {
  schema: resursaSchema,
  guards: { create: adminOnly, update: adminOnly, remove: adminOnly },
});
