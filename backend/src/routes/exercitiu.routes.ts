import { Router } from 'express';
import {
  createExercitiu, deleteExercitiu, getExercitiu, listExercitii, updateExercitiu,
} from '../controllers/exercitiu.controller';
import { validateBody } from '../middlewares/validateBody';
import { exercitiuSchema } from '../validation/exercitiu.schema';

/** STRATUL DE RUTE: doar leagă URL-urile de controllere. */
const router = Router();

router.get('/', listExercitii);
router.get('/:id', getExercitiu);
// POST / PUT / DELETE vor fi accesibile doar adminului la perechea 7.4.
router.post('/', validateBody(exercitiuSchema), createExercitiu);
router.put('/:id', validateBody(exercitiuSchema), updateExercitiu);
router.delete('/:id', deleteExercitiu);

export default router;
