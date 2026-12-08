import { Router } from 'express';
import { authController } from '../controllers/auth.controller';
import { authenticate } from '../middlewares/auth';
import { loginLimiter } from '../middlewares/loginLimiter';
import { validateBody } from '../middlewares/validateBody';
import { loginSchema, registerSchema } from '../validation/auth.schema';

const router = Router();

router.post('/register', validateBody(registerSchema), authController.register);
router.post('/login', loginLimiter, validateBody(loginSchema), authController.login);
router.get('/me', authenticate, authController.me);

export default router;
