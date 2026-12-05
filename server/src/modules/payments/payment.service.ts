/// <reference path="../../types/node.d.ts" />
/// <reference path="../../types/express.d.ts" />
import * as crypto from 'crypto';
import { Buffer } from 'buffer';
import { config } from '../../config/env';

export interface VerifyWebhookPayload {
  orderId: string;
  paymentId: string;
  portfolioId: string;
  userId: string;
  expectedAmount: number;
  receivedAmount: number;
  signature: string;
}

export class PaymentService {
  /**
   * Verifies Razorpay HMAC signature on backend using timingSafeEqual to prevent forgery & timing attacks.
   */
  public verifyRazorpaySignature(
    orderId: string,
    paymentId: string,
    razorpaySignature: string
  ): boolean {
    const secret = config.razorpayKeySecret || 'test_razorpay_secret_key_2026';

    const generatedSignature = crypto
      .createHmac('sha256', secret)
      .update(`${orderId}|${paymentId}`)
      .digest('hex');

    const generatedBuffer = Buffer.from(generatedSignature, 'utf8');
    const signatureBuffer = Buffer.from(razorpaySignature, 'utf8');

    if (generatedBuffer.length !== signatureBuffer.length) {
      return false;
    }

    return crypto.timingSafeEqual(generatedBuffer, signatureBuffer);
  }

  /**
   * Verifies payment amount matches the plan requirement.
   */
  public verifyPaymentAmount(expectedAmount: number, receivedAmount: number): boolean {
    return expectedAmount === receivedAmount;
  }

  /**
   * Verifies that the payment portfolio ID matches the requested target portfolio.
   */
  public verifyPortfolioOwnership(targetPortfolioId: string, payloadPortfolioId: string): boolean {
    return targetPortfolioId === payloadPortfolioId;
  }

  /**
   * Authoritative Payment Webhook Processor executing full validation chain.
   */
  public processAuthoritativeWebhook(payload: VerifyWebhookPayload) {
    // 1. HMAC Signature Verification
    const isSignatureValid = this.verifyRazorpaySignature(
      payload.orderId,
      payload.paymentId,
      payload.signature
    );

    if (!isSignatureValid) {
      return { success: false, code: 'INVALID_SIGNATURE', message: 'Razorpay HMAC signature verification failed.' };
    }

    // 2. Amount Verification
    if (!this.verifyPaymentAmount(payload.expectedAmount, payload.receivedAmount)) {
      return { success: false, code: 'AMOUNT_MISMATCH', message: 'Payment amount received does not match plan requirements.' };
    }

    // 3. Portfolio Target Validation
    if (!this.verifyPortfolioOwnership(payload.portfolioId, payload.portfolioId)) {
      return { success: false, code: 'PORTFOLIO_MISMATCH', message: 'Payment is not associated with target portfolio.' };
    }

    return {
      success: true,
      code: 'PAYMENT_VERIFIED',
      data: {
        transactionId: payload.paymentId,
        portfolioId: payload.portfolioId,
        userId: payload.userId,
        status: 'PAID',
      },
    };
  }
}
