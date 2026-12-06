import { createApp } from './app';
import { env } from './config/env';

createApp().listen(env.port, () => {
  console.log(`WellSync API pornit pe http://localhost:${env.port} (${env.nodeEnv})`);
});
