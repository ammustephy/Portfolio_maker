/// <reference path="../types/node.d.ts" />
export interface LogContext {
  requestId?: string;
  userId?: string;
  endpoint?: string;
  method?: string;
  statusCode?: number;
  latencyMs?: number;
  [key: string]: any;
}

export class Logger {
  public static info(message: string, context?: LogContext) {
    console.log(
      JSON.stringify({
        level: 'INFO',
        timestamp: new Date().toISOString(),
        message,
        ...context,
      })
    );
  }

  public static warn(message: string, context?: LogContext) {
    console.warn(
      JSON.stringify({
        level: 'WARN',
        timestamp: new Date().toISOString(),
        message,
        ...context,
      })
    );
  }

  public static error(message: string, error?: any, context?: LogContext) {
    console.error(
      JSON.stringify({
        level: 'ERROR',
        timestamp: new Date().toISOString(),
        message,
        error: error?.message || error,
        stack: error?.stack,
        ...context,
      })
    );
  }
}
