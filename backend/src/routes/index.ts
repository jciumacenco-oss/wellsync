import { Router } from 'express';
import { pool } from '../db/client';
import exercitiuRoutes from './exercitiu.routes';

const router = Router();

router.get('/health', (_req, res) => {
  res.json({ status: 'ok' });
});

/** Verifică și conexiunea la baza de date. */
router.get('/health/db', async (_req, res) => {
  try {
    await pool.query('select 1');
    res.json({ status: 'ok', database: 'up' });
  } catch {
    res.status(503).json({ status: 'error', database: 'down' });
  }
});

router.use('/exercitii', exercitiuRoutes);

export default router;
