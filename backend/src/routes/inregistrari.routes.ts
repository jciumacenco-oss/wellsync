import { createController } from '../controllers/base.controller';
import { inregistrariStare } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import type { ListQueryConfig } from '../utils/listQuery';
import { inregistrareSchema } from '../validation/entities.schema';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: inregistrariStare, search: ['notaText'] });
export const inregistrariService = createService(repository, 'Înregistrarea nu există.');

/** Configurația listării, refolosită și de endpoint-ul cu relație /utilizatori/:id/inregistrari. */
export const inregistrariListConfig: ListQueryConfig = {
  sortable: ['id', 'data', 'scorStare'],
  defaultSort: { field: 'data', order: 'desc' },
  filters: { idUtilizator: 'int', data: 'date', scorStare: 'int' },
};

const controller = createController(inregistrariService, inregistrariListConfig);

export default crudRouter(controller, { schema: inregistrareSchema });
