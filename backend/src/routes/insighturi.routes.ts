import { createController } from '../controllers/base.controller';
import { insighturiCorelatie } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { insightSchema } from '../validation/entities.schema';
import { authenticate } from '../middlewares/auth';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: insighturiCorelatie });
const service = createService(repository, 'Insight-ul nu există.');
const controller = createController(service, {
  sortable: ['id', 'dataGenerare'],
  defaultSort: { field: 'dataGenerare', order: 'desc' },
  filters: { idUtilizator: 'int', tipInsight: 'string' },
}, { ownerField: 'idUtilizator' });

// Date personale: autentificare obligatorie; clientul lucrează doar cu datele lui (ownerField).
const auth = [authenticate];
export default crudRouter(controller, {
  schema: insightSchema,
  guards: { list: auth, read: auth, create: auth, update: auth, remove: auth },
});
