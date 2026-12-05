import { Queue } from 'bullmq';

const redisUrl = process.env.REDIS_URL || 'redis://localhost:6379';

export const AI_QUEUE_NAME = 'showfolio-ai-generation';

export const aiQueue = new Queue(AI_QUEUE_NAME, {
    connection: {
        url: redisUrl,
    },

    defaultJobOptions: {
        attempts: 3,

        backoff: {
            type: 'exponential',
            delay: 2000,
        },

        removeOnComplete: {
            age: 3600,
            count: 1000,
        },

        removeOnFail: {
            age: 86400,
        },
    },
});