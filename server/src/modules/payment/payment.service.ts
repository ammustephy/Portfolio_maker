import Razorpay from 'razorpay';
import prisma from '../../database/prisma';
import { config } from '../../config/env';

export class PaymentService {
    private razorpay: Razorpay;

    constructor() {
        if (config.razorpayKeyId && config.razorpayKeySecret) {
            this.razorpay = new Razorpay({
                key_id: config.razorpayKeyId,
                key_secret: config.razorpayKeySecret,
            });
        } else {
            this.razorpay = null as any;
        }
    }


    async createOrder(
        userId: string,
        portfolioId: string,
        amount: number,
        currency: string = 'INR',
    ) {
        if (!this.razorpay) {
            throw new Error('RAZORPAY_NOT_CONFIGURED');
        }
        const portfolio = await prisma.portfolio.findFirst({
            where: {
                id: portfolioId,
                userId,
            },
        });

        if (!portfolio) {
            throw new Error('PORTFOLIO_NOT_FOUND');
        }

        if (portfolio.isPaid) {
            throw new Error('PORTFOLIO_ALREADY_PAID');
        }

        const order = await this.razorpay.orders.create({
            amount: amount * 100,
            currency,
            receipt: `portfolio_${portfolioId}`,
        });

        await prisma.payment.create({
            data: {
                userId,
                portfolioId,
                amount,
                currency,
                provider: 'RAZORPAY',
                transactionId: order.id,
                status: 'PENDING',
            },
        });

        return order;
    }
}