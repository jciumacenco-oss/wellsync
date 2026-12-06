import { Router } from 'express';
import exercitiuRoutes from './exercitiu.routes';

const router = Router();

router.get('/health', (_req, res) => {
  res.json({ status: 'ok' });
});

router.use('/exercitii', exercitiuRoutes);

export default router;
