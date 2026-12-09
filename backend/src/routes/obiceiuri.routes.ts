import { createController } from '../controllers/base.controller';
import { obiceiuriZilnice } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { obiceiSchema } from '../validation/entities.schema';
import { authenticate } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: obiceiuriZilnice });
const service = createService(repository, 'Înregistrarea de obiceiuri nu există.');
const controller = createController(service, {
  sortable: ['id', 'data', 'wellbeingScore'],
  defaultSort: { field: 'data', order: 'desc' },
  filters: { idUtilizator: 'int', data: 'date' },
}, { ownerField: 'idUtilizator' });

// Date personale: autentificare obligatorie; clientul lucrează doar cu datele lui (ownerField).
const auth = [authenticate];
export default crudRouter(controller, {
  schema: obiceiSchema,
  guards: { list: auth, read: auth, create: auth, update: auth, remove: auth },
});
