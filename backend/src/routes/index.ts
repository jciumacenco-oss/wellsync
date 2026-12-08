import { Router } from 'express';
import { pool } from '../db/client';
import authRoutes from './auth.routes';
import exercitiiRoutes from './exercitii.routes';
import inregistrariRoutes from './inregistrari.routes';
import insighturiRoutes from './insighturi.routes';
import obiceiuriRoutes from './obiceiuri.routes';
import perioadeRoutes from './perioade-academice.routes';
import resurseRoutes from './resurse.routes';
import sesiuniSomnRoutes from './sesiuni-somn.routes';
import utilizatoriRoutes from './utilizatori.routes';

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

router.use('/auth', authRoutes);
router.use('/exercitii', exercitiiRoutes);
router.use('/resurse', resurseRoutes);
router.use('/utilizatori', utilizatoriRoutes);
router.use('/inregistrari', inregistrariRoutes);
router.use('/sesiuni-somn', sesiuniSomnRoutes);
router.use('/obiceiuri', obiceiuriRoutes);
router.use('/perioade-academice', perioadeRoutes);
router.use('/insighturi', insighturiRoutes);

export default router;
