interface Console {
  log(...args: any[]): void;
  warn(...args: any[]): void;
  error(...args: any[]): void;
  info(...args: any[]): void;
  table(tabularData?: any, properties?: string[]): void;
  time(label?: string): void;
  timeEnd(label?: string): void;
}

declare var console: Console;
declare var require: any;
declare var module: any;
declare var Buffer: any;

declare function setTimeout(handler: (...args: any[]) => void, timeout?: number, ...args: any[]): any;
declare function clearTimeout(handle?: any): void;
declare function setInterval(handler: (...args: any[]) => void, timeout?: number, ...args: any[]): any;
declare function clearInterval(handle?: any): void;

declare namespace NodeJS {
  interface ProcessEnv {
    [key: string]: string | undefined;
    PORT?: string;
    NODE_ENV?: string;
    JWT_SECRET?: string;
    JWT_REFRESH_SECRET?: string;
    AI_PROVIDER?: string;
    AI_API_KEY?: string;
    RAZORPAY_KEY_ID?: string;
    RAZORPAY_KEY_SECRET?: string;
    STRIPE_SECRET_KEY?: string;
    STRIPE_WEBHOOK_SECRET?: string;
    CLOUDINARY_CLOUD_NAME?: string;
    CLOUDINARY_API_KEY?: string;
    CLOUDINARY_API_SECRET?: string;
    DATABASE_URL?: string;
  }

  interface Process {
    env: ProcessEnv;
    uptime(): number;
    memoryUsage(): {
      rss: number;
      heapTotal: number;
      heapUsed: number;
      external: number;
      arrayBuffers?: number;
    };
  }
}

declare var process: NodeJS.Process;
