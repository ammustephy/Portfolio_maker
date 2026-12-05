/// <reference path="./types/node.d.ts" />

import { Worker, Job } from 'bullmq';
import { AIService } from './modules/ai/ai.service';
import { Logger } from './utils/logger';
import { AI_QUEUE_NAME } from './queues/ai.queue';

const redisUrl = process.env.REDIS_URL || 'redis://localhost:6379';

const aiService = new AIService();

const worker = new Worker(
  AI_QUEUE_NAME,
  async (job: Job) => {
    Logger.info('AI job received by BullMQ worker', {
      jobId: job.id,
      jobName: job.name,
    });

    try {
      const result = await aiService.generatePortfolioContent(job.data);

      Logger.info('AI job completed successfully', {
        jobId: job.id,
      });

      return result;
    } catch (error) {
      Logger.error('AI job failed', {
        jobId: job.id,
        error,
      });

      throw error;
    }
  },
  {
    connection: {
      url: redisUrl,
    },
    concurrency: 4,
  }
);

worker.on('completed', (job) => {
  Logger.info('BullMQ job completed', {
    jobId: job.id,
  });
});

worker.on('failed', (job, error) => {
  Logger.error('BullMQ job failed', {
    jobId: job?.id,
    error,
  });
});

worker.on('error', (error) => {
  Logger.error('BullMQ worker error', {
    error,
  });
});

Logger.info('SHOWFOLIO BullMQ AI Worker started', {
  queue: AI_QUEUE_NAME,
  concurrency: 4,
  redisUrl,
});

const shutdown = async () => {
  Logger.info('Shutting down BullMQ worker...');

  await worker.close();

  Logger.info('BullMQ worker stopped gracefully.');

  process.exit(0);
};

process.on('SIGTERM', shutdown);
process.on('SIGINT', shutdown);