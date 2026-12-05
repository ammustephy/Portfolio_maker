/// <reference path="../types/jest.d.ts" />
import * as jwt from 'jsonwebtoken';

describe('SHOWFOLIO Auth Security Tests', () => {
  const secretKey = 'test_secret_key';

  it('should generate valid JWT access tokens', () => {
    const payload = { id: 'usr_1', email: 'test@example.com', role: 'USER' };
    const token = jwt.sign(payload, secretKey, { expiresIn: '15m' });

    expect(token).toBeDefined();

    const decoded = jwt.verify(token, secretKey) as any;
    expect(decoded.id).toBe('usr_1');
    expect(decoded.email).toBe('test@example.com');
  });

  it('should reject expired JWT tokens', () => {
    const payload = { id: 'usr_1', email: 'test@example.com' };
    const token = jwt.sign(payload, secretKey, { expiresIn: '-1s' });

    expect(() => {
      jwt.verify(token, secretKey);
    }).toThrow();
  });
});
