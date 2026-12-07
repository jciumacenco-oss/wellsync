import { createController } from '../controllers/base.controller';
import { exercitii } from '../db/schema';
import { createRepository } from '../repositories/base.repository';
import { createService } from '../services/base.service';
import { exercitiuSchema } from '../validation/exercitiu.schema';
import { crudRouter } from './crudRouter';

const repository = createRepository({ table: exercitii, search: ['titlu', 'descriere'] });
export const exercitiiService = createService(repository, 'Exercițiul nu există.');

const controller = createController(exercitiiService, {
  sortable: ['id', 'titlu', 'durataMinute', 'categorie'],
  defaultSort: { field: 'id', order: 'asc' },
  filters: { categorie: 'string' },
});

// POST / PUT / DELETE vor fi accesibile doar adminului la perechea 7.4 (writeGuards).
export default crudRouter(controller, { schema: exercitiuSchema });
