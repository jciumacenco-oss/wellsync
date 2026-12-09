import { createController } from '../controllers/base.controller';
import { inregistrariStare } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import type { ListQueryConfig } from '../utils/listQuery';
import { inregistrareSchema } from '../validation/entities.schema';
import { authenticate } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: inregistrariStare, search: ['notaText'] });
export const inregistrariService = createService(repository, 'Înregistrarea nu există.');

/** Configurația listării, refolosită și de endpoint-ul cu relație /utilizatori/:id/inregistrari. */
export const inregistrariListConfig: ListQueryConfig = {
  sortable: ['id', 'data', 'scorStare'],
  defaultSort: { field: 'data', order: 'desc' },
  filters: { idUtilizator: 'int', data: 'date', scorStare: 'int' },
};

const controller = createController(inregistrariService, inregistrariListConfig, { ownerField: 'idUtilizator' });

// Date personale: autentificare obligatorie; clientul lucrează doar cu datele lui (ownerField).
const auth = [authenticate];
export default crudRouter(controller, {
  schema: inregistrareSchema,
  guards: { list: auth, read: auth, create: auth, update: auth, remove: auth },
});
