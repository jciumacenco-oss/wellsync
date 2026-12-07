import { createController } from '../controllers/base.controller';
import { sesiuniSomn } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { sesiuneSomnSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: sesiuniSomn });
const service = createService(repository, 'Sesiunea de somn nu există.');
const controller = createController(service, {
  sortable: ['id', 'data', 'durataOre'],
  defaultSort: { field: 'data', order: 'desc' },
  filters: { idUtilizator: 'int', data: 'date' },
});

export default crudRouter(controller, { schema: sesiuneSomnSchema });
