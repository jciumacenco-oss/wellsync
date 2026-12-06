import { Router } from 'express';
import { getExercitiu, listExercitii } from '../controllers/exercitiu.controller';

/** STRATUL DE RUTE: doar leagă URL-urile de controllere. */
const router = Router();

router.get('/', listExercitii);
router.get('/:id', getExercitiu);

export default router;
