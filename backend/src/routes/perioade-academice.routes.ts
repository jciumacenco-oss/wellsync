import { createController } from '../controllers/base.controller';
import { perioadeAcademice } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { perioadaSchema } from '../validation/entities.schema';
import { authenticate } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: perioadeAcademice });
const service = createService(repository, 'Perioada academică nu există.');
const controller = createController(service, {
  sortable: ['id', 'dataInceput', 'dataSfarsit'],
  defaultSort: { field: 'dataInceput', order: 'desc' },
  filters: { idUtilizator: 'int' },
}, { ownerField: 'idUtilizator' });

// Date personale: autentificare obligatorie; clientul lucrează doar cu datele lui (ownerField).
const auth = [authenticate];
export default crudRouter(controller, {
  schema: perioadaSchema,
  guards: { list: auth, read: auth, create: auth, update: auth, remove: auth },
});
