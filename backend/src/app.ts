import express from 'express';
import { errorHandler, routeNotFound } from './middlewares/errorHandler';
import routes from './routes';

/** Construiește aplicația Express (separat de pornirea serverului, ca să poată fi testată). */
export function createApp() {
  const app = express();
  app.use(express.json());
  app.use(routes);
  app.use(routeNotFound);
  app.use(errorHandler);
  return app;
}
