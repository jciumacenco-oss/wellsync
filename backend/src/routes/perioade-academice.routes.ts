import { createController } from '../controllers/base.controller';
import { perioadeAcademice } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { perioadaSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: perioadeAcademice });
const service = createService(repository, 'Perioada academică nu există.');
const controller = createController(service, {
  sortable: ['id', 'dataInceput', 'dataSfarsit'],
  defaultSort: { field: 'dataInceput', order: 'desc' },
  filters: { idUtilizator: 'int' },
});

export default crudRouter(controller, { schema: perioadaSchema });
