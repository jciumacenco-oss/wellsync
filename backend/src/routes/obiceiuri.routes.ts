import { createController } from '../controllers/base.controller';
import { obiceiuriZilnice } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { obiceiSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: obiceiuriZilnice });
const service = createService(repository, 'Înregistrarea de obiceiuri nu există.');
const controller = createController(service, {
  sortable: ['id', 'data', 'wellbeingScore'],
  defaultSort: { field: 'data', order: 'desc' },
  filters: { idUtilizator: 'int', data: 'date' },
});

export default crudRouter(controller, { schema: obiceiSchema });
