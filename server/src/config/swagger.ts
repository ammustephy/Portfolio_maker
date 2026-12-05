/// <reference path="../types/node.d.ts" />

export const swaggerSpec = {
  openapi: '3.0.0',
  info: {
    title: 'SHOWFOLIO AI Portfolio Platform API Specification',
    version: '1.0.0',
    description: 'Production-ready REST API for AI portfolio generation, payment verifications, WebGL rendering, and document exports.',
  },
  servers: [
    {
      url: 'http://localhost:5000/api/v1',
      description: 'Local Development Server',
    },
    {
      url: 'https://api.showfolio.com/v1',
      description: 'Production API Server',
    },
  ],
  paths: {
    '/health': {
      get: {
        summary: 'System Health Check Endpoint',
        responses: {
          '200': { description: 'Server operational', content: { 'application/json': { example: { status: 'ok' } } } },
        },
      },
    },
    '/metrics': {
      get: {
        summary: 'System Telemetry & Performance Metrics',
        responses: {
          '200': { description: 'Telemetry metrics returned successfully' },
        },
      },
    },
    '/ai/generate-job': {
      post: {
        summary: 'Enqueue Non-blocking AI Portfolio Generation Job (BullMQ + Redis)',
        requestBody: {
          required: true,
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  name: { type: 'string' },
                  title: { type: 'string' },
                  bio: { type: 'string' },
                  skills: { type: 'array', items: { type: 'string' } },
                  industry: { type: 'string' },
                  template: { type: 'string' },
                },
              },
            },
          },
        },
        responses: {
          '202': { description: 'Job enqueued successfully' },
        },
      },
    },
    '/payments/verify': {
      post: {
        summary: 'Verify Razorpay / Stripe Payment HMAC Webhook Signature',
        responses: {
          '200': { description: 'Payment signature verified and portfolio marked as PAID' },
        },
      },
    },
    '/portfolios/{id}/export/html': {
      post: {
        summary: 'Export Portfolio as Standalone HTML/CSS/JS ZIP Package',
        responses: {
          '200': { description: 'Static bundle generated and ready for download' },
        },
      },
    },
    '/portfolios/{id}/export/pdf': {
      post: {
        summary: 'Export Portfolio as ATS-optimized PDF Resume',
        responses: {
          '200': { description: 'PDF Resume data generated successfully' },
        },
      },
    },
  },
};
