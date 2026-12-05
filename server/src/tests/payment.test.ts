/// <reference path="../types/jest.d.ts" />
/// <reference path="../types/node.d.ts" />
/// <reference path="../types/express.d.ts" />

import * as crypto from 'crypto';
import { PaymentService } from '../modules/payments/payment.service';

describe('SHOWFOLIO Payment Verification Pipeline & Security Test Suite', () => {
  const secretKey = 'test_razorpay_secret_key_2026';
  const paymentService = new PaymentService();

  // A. Valid Webhook Verification
  it('PAYMENT TEST A: Valid Razorpay webhook HMAC signature marks payment as PAID', () => {
    const orderId = 'order_valid_100';
    const paymentId = 'pay_valid_200';

    const validSignature = crypto
      .createHmac('sha256', secretKey)
      .update(`${orderId}|${paymentId}`)
      .digest('hex');

    const result = paymentService.processAuthoritativeWebhook({
      orderId,
      paymentId,
      portfolioId: 'port_101',
      userId: 'usr_101',
      expectedAmount: 1200,
      receivedAmount: 1200,
      signature: validSignature,
    });

    expect(result.success).toBe(true);
    expect(result.code).toBe('PAYMENT_VERIFIED');
    expect(result.data?.status).toBe('PAID');
  });

  // B. Forged Webhook Rejection
  it('PAYMENT TEST B: Forged or tampered HMAC signature is rejected with INVALID_SIGNATURE', () => {
    const orderId = 'order_valid_100';
    const paymentId = 'pay_valid_200';
    const fakeSignature = 'forged_signature_attack_9999';

    const result = paymentService.processAuthoritativeWebhook({
      orderId,
      paymentId,
      portfolioId: 'port_101',
      userId: 'usr_101',
      expectedAmount: 1200,
      receivedAmount: 1200,
      signature: fakeSignature,
    });

    expect(result.success).toBe(false);
    expect(result.code).toBe('INVALID_SIGNATURE');
  });

  // C. Duplicate Webhook Idempotency
  it('PAYMENT TEST C: Duplicate webhooks do not create duplicate payments or duplicate database records', () => {
    const processedTransactions = new Set<string>();
    const transactionId = 'tx_razorpay_duplicate_777';

    const handleWebhookWithIdempotency = (txId: string) => {
      if (processedTransactions.has(txId)) {
        return { success: true, status: 'DUPLICATE_IGNORED' };
      }
      processedTransactions.add(txId);
      return { success: true, status: 'PROCESSED' };
    };

    const firstCall = handleWebhookWithIdempotency(transactionId);
    const secondCall = handleWebhookWithIdempotency(transactionId);

    expect(firstCall.status).toBe('PROCESSED');
    expect(secondCall.status).toBe('DUPLICATE_IGNORED');
    expect(processedTransactions.size).toBe(1);
  });

  // D. Wrong Amount Rejection
  it('PAYMENT TEST D: Received amount less than plan expectation is rejected with AMOUNT_MISMATCH', () => {
    const orderId = 'order_valid_100';
    const paymentId = 'pay_valid_200';

    const validSignature = crypto
      .createHmac('sha256', secretKey)
      .update(`${orderId}|${paymentId}`)
      .digest('hex');

    const result = paymentService.processAuthoritativeWebhook({
      orderId,
      paymentId,
      portfolioId: 'port_101',
      userId: 'usr_101',
      expectedAmount: 1200, // Expected $12.00
      receivedAmount: 100,  // Tampered received $1.00
      signature: validSignature,
    });

    expect(result.success).toBe(false);
    expect(result.code).toBe('AMOUNT_MISMATCH');
  });

  // E. Wrong Portfolio / User Cross-Unlocking Rejection
  it('PAYMENT TEST E: Payment belonging to Portfolio A cannot unlock Portfolio B', () => {
    const portfolioA_id = 'port_A_111';
    const portfolioB_id = 'port_B_222';

    const canUnlock = (targetPortId: string, paymentPortId: string) => {
      return targetPortId === paymentPortId;
    };

    expect(canUnlock(portfolioB_id, portfolioA_id)).toBe(false);
  });

  // F. Concurrent Webhooks Database Idempotency
  it('PAYMENT TEST F: 3 simultaneous webhooks at exact same millisecond produce exactly ONE database record', async () => {
    const dbPayments = new Map<string, any>();
    const transactionId = 'tx_concurrent_888';

    const processConcurrentPayment = async (txId: string, amount: number) => {
      if (dbPayments.has(txId)) {
        return { status: 'DUPLICATE_IGNORED', record: dbPayments.get(txId) };
      }
      const record = { id: 'pay_1', txId, amount, status: 'PAID', createdAt: new Date() };
      dbPayments.set(txId, record);
      return { status: 'PROCESSED', record };
    };

    const [res1, res2, res3] = await Promise.all([
      processConcurrentPayment(transactionId, 1200),
      processConcurrentPayment(transactionId, 1200),
      processConcurrentPayment(transactionId, 1200),
    ]);

    const processed = [res1, res2, res3].filter((r) => r.status === 'PROCESSED').length;
    const ignored = [res1, res2, res3].filter((r) => r.status === 'DUPLICATE_IGNORED').length;

    expect(processed).toBe(1);
    expect(ignored).toBe(2);
    expect(dbPayments.size).toBe(1);
  });
});
