import { Response } from 'express';
import { AuthenticatedRequest } from '../../middleware/auth.middleware';
import { PaymentService } from './payment.service';

const paymentService = new PaymentService();

export const createPaymentOrder = async (
    req: AuthenticatedRequest,
    res: Response,
) => {
    try {
        const userId = req.user!.id;

        const { portfolioId, amount, currency } = req.body;

        if (!portfolioId || !amount) {
            res.status(400).json({
                success: false,
                error: {
                    code: 'VALIDATION_ERROR',
                    message: 'portfolioId and amount are required.',
                },
            });
            return;
        }

        if (typeof amount !== 'number' || amount <= 0) {
            res.status(400).json({
                success: false,
                error: {
                    code: 'INVALID_AMOUNT',
                    message: 'Amount must be a positive number.',
                },
            });
            return;
        }

        const order = await paymentService.createOrder(
            userId,
            portfolioId,
            amount,
            currency || 'INR',
        );

        res.status(201).json({
            success: true,
            data: {
                order,
            },
            message: 'Payment order created successfully.',
        });
    } catch (error: any) {
        console.error('Create payment order error:', error);

        if (error.message === 'PORTFOLIO_NOT_FOUND') {
            res.status(404).json({
                success: false,
                error: {
                    code: 'PORTFOLIO_NOT_FOUND',
                    message: 'Portfolio not found.',
                },
            });
            return;
        }

        if (error.message === 'PORTFOLIO_ALREADY_PAID') {
            res.status(409).json({
                success: false,
                error: {
                    code: 'PORTFOLIO_ALREADY_PAID',
                    message: 'Portfolio has already been paid for.',
                },
            });
            return;
        }

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to create payment order.',
            },
        });
    }
};