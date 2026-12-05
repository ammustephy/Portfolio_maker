import { Router } from 'express';
import { authenticateJwt } from '../../middleware/auth.middleware';
import { createPaymentOrder } from './payment.controller';

const router = Router();

router.post(
    '/create-order',
    authenticateJwt,
    createPaymentOrder,
);

export default router;