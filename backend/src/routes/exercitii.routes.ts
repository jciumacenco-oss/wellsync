import { createController } from '../controllers/base.controller';
import { exercitii } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { exercitiuSchema } from '../validation/exercitiu.schema';
import { authenticate, requireRole } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: exercitii, search: ['titlu', 'descriere'] });
export const exercitiiService = createService(repository, 'Exercițiul nu există.');

const controller = createController(exercitiiService, {
  sortable: ['id', 'titlu', 'durataMinute', 'categorie'],
  defaultSort: { field: 'id', order: 'asc' },
  filters: { categorie: 'string' },
});

// Citirea e publică (conținut comun); crearea, modificarea și ștergerea cer rol de administrator.
const adminOnly = [authenticate, requireRole('admin')];
export default crudRouter(controller, {
  schema: exercitiuSchema,
  guards: { create: adminOnly, update: adminOnly, remove: adminOnly },
});
