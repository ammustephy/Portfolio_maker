import 'express';
import Router, { Request, Response } from 'express';

const router = Router();
declare module 'express-serve-static-core' {
  interface Request {
    body: any;
    params: any;
    query: any;
  }
}

declare module 'cors' {
  function cors(options?: any): any;
  export default cors;
}

declare module 'helmet' {
  function helmet(options?: any): any;
  export default helmet;
}

declare module 'dotenv' {
  export function config(options?: any): any;
}

declare module 'jsonwebtoken' {
  export function sign(payload: any, secretOrPrivateKey: string, options?: any): string;
  export function verify(token: string, secretOrPublicKey: string, options?: any): any;
  export function decode(token: string, options?: any): any;
}

declare module 'crypto' {
  export function createHmac(algorithm: string, key: any): {
    update(data: any): {
      digest(encoding: string): string;
    };
  };
  export function timingSafeEqual(a: any, b: any): boolean;
  export function randomBytes(size: number): any;
}

declare module 'buffer' {
  export class Buffer {
    static from(data: any, encoding?: string): any;
    static isBuffer(obj: any): boolean;
    length: number;
  }
}

declare module 'perf_hooks' {
  export const performance: {
    now(): number;
  };
}