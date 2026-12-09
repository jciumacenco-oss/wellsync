import { createController } from '../controllers/base.controller';
import { sesiuniSomn } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { sesiuneSomnSchema } from '../validation/entities.schema';
import { authenticate } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: sesiuniSomn });
const service = createService(repository, 'Sesiunea de somn nu există.');
const controller = createController(service, {
  sortable: ['id', 'data', 'durataOre'],
  defaultSort: { field: 'data', order: 'desc' },
  filters: { idUtilizator: 'int', data: 'date' },
}, { ownerField: 'idUtilizator' });

// Date personale: autentificare obligatorie; clientul lucrează doar cu datele lui (ownerField).
const auth = [authenticate];
export default crudRouter(controller, {
  schema: sesiuneSomnSchema,
  guards: { list: auth, read: auth, create: auth, update: auth, remove: auth },
});
