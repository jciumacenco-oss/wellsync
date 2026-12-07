import { createController } from '../controllers/base.controller';
import { insighturiCorelatie } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { insightSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: insighturiCorelatie });
const service = createService(repository, 'Insight-ul nu există.');
const controller = createController(service, {
  sortable: ['id', 'dataGenerare'],
  defaultSort: { field: 'dataGenerare', order: 'desc' },
  filters: { idUtilizator: 'int', tipInsight: 'string' },
});

export default crudRouter(controller, { schema: insightSchema });
