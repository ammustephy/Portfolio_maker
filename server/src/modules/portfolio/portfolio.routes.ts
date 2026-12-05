import Router, { Request, Response } from 'express';
import {
    authenticateJwt,
    AuthenticatedRequest,
} from '../../middleware/auth.middleware';
import {
    PortfolioService,
    CreatePortfolioInput,
    UpdatePortfolioInput,
} from './portfolio.service';

const router = Router();

const portfolioService = new PortfolioService();

/**
 * POST /api/v1/portfolios
 * Create a new portfolio
 */
router.post(
    '/',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            const { slug, industryId, templateId, contentJson } = req.body;

            if (
                !slug ||
                !industryId ||
                !templateId ||
                contentJson === undefined
            ) {
                return res.status(400).json({
                    success: false,
                    error: {
                        code: 'VALIDATION_ERROR',
                        message:
                            'Slug, industryId, templateId and contentJson are required.',
                    },
                });
            }

            const input: CreatePortfolioInput = {
                userId: req.user!.id,
                slug,
                industryId,
                templateId,
                contentJson,
            };

            const portfolio = await portfolioService.create(input);

            return res.status(201).json({
                success: true,
                data: {
                    portfolio,
                },
                message: 'Portfolio created successfully.',
            });
        } catch (error) {
            if (error instanceof Error) {
                if (error.message === 'INDUSTRY_NOT_FOUND') {
                    return res.status(404).json({
                        success: false,
                        error: {
                            code: 'INDUSTRY_NOT_FOUND',
                            message: 'Industry not found.',
                        },
                    });
                }

                if (error.message === 'TEMPLATE_NOT_FOUND') {
                    return res.status(404).json({
                        success: false,
                        error: {
                            code: 'TEMPLATE_NOT_FOUND',
                            message: 'Template not found.',
                        },
                    });
                }

                if (error.message === 'TEMPLATE_INDUSTRY_MISMATCH') {
                    return res.status(400).json({
                        success: false,
                        error: {
                            code: 'TEMPLATE_INDUSTRY_MISMATCH',
                            message:
                                'The selected template does not belong to the selected industry.',
                        },
                    });
                }

                if (error.message === 'SLUG_ALREADY_EXISTS') {
                    return res.status(409).json({
                        success: false,
                        error: {
                            code: 'SLUG_ALREADY_EXISTS',
                            message: 'A portfolio with this slug already exists.',
                        },
                    });
                }
            }

            console.error('Create portfolio error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to create portfolio.',
                },
            });
        }
    }
);

/**
 * GET /api/v1/portfolios
 * Get portfolios belonging to the authenticated user
 */
router.get(
    '/',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            const portfolios = await portfolioService.getMyPortfolios(
                req.user!.id
            );

            return res.status(200).json({
                success: true,
                data: {
                    portfolios,
                },
                message: 'Portfolios retrieved successfully.',
            });
        } catch (error) {
            console.error('Get portfolios error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to retrieve portfolios.',
                },
            });
        }
    }
);

/**
 * GET /api/v1/portfolios/:id
 * Get one portfolio belonging to the authenticated user
 */
router.get(
    '/:id',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            const portfolio = await portfolioService.getById(
                req.user!.id,
                req.params.id
            );

            if (!portfolio) {
                return res.status(404).json({
                    success: false,
                    error: {
                        code: 'PORTFOLIO_NOT_FOUND',
                        message: 'Portfolio not found.',
                    },
                });
            }

            return res.status(200).json({
                success: true,
                data: {
                    portfolio,
                },
                message: 'Portfolio retrieved successfully.',
            });
        } catch (error) {
            console.error('Get portfolio error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to retrieve portfolio.',
                },
            });
        }
    }
);

/**
 * PATCH /api/v1/portfolios/:id
 * Update a portfolio belonging to the authenticated user
 */
router.patch(
    '/:id',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            const { slug, industryId, templateId, contentJson } = req.body;

            const input: UpdatePortfolioInput = {
                ...(slug !== undefined && { slug }),
                ...(industryId !== undefined && { industryId }),
                ...(templateId !== undefined && { templateId }),
                ...(contentJson !== undefined && { contentJson }),
            };

            const portfolio = await portfolioService.update(
                req.user!.id,
                req.params.id,
                input
            );

            return res.status(200).json({
                success: true,
                data: {
                    portfolio,
                },
                message: 'Portfolio updated successfully.',
            });
        } catch (error) {
            if (error instanceof Error) {
                if (error.message === 'PORTFOLIO_NOT_FOUND') {
                    return res.status(404).json({
                        success: false,
                        error: {
                            code: 'PORTFOLIO_NOT_FOUND',
                            message: 'Portfolio not found.',
                        },
                    });
                }

                if (error.message === 'INDUSTRY_NOT_FOUND') {
                    return res.status(404).json({
                        success: false,
                        error: {
                            code: 'INDUSTRY_NOT_FOUND',
                            message: 'Industry not found.',
                        },
                    });
                }

                if (error.message === 'TEMPLATE_NOT_FOUND') {
                    return res.status(404).json({
                        success: false,
                        error: {
                            code: 'TEMPLATE_NOT_FOUND',
                            message: 'Template not found.',
                        },
                    });
                }

                if (error.message === 'TEMPLATE_INDUSTRY_MISMATCH') {
                    return res.status(400).json({
                        success: false,
                        error: {
                            code: 'TEMPLATE_INDUSTRY_MISMATCH',
                            message:
                                'The selected template does not belong to the selected industry.',
                        },
                    });
                }

                if (error.message === 'SLUG_ALREADY_EXISTS') {
                    return res.status(409).json({
                        success: false,
                        error: {
                            code: 'SLUG_ALREADY_EXISTS',
                            message: 'A portfolio with this slug already exists.',
                        },
                    });
                }
            }

            console.error('Update portfolio error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to update portfolio.',
                },
            });
        }
    }
);

/**
 * DELETE /api/v1/portfolios/:id
 * Delete a portfolio belonging to the authenticated user
 */
router.delete(
    '/:id',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            await portfolioService.delete(
                req.user!.id,
                req.params.id
            );

            return res.status(200).json({
                success: true,
                data: null,
                message: 'Portfolio deleted successfully.',
            });
        } catch (error) {
            if (
                error instanceof Error &&
                error.message === 'PORTFOLIO_NOT_FOUND'
            ) {
                return res.status(404).json({
                    success: false,
                    error: {
                        code: 'PORTFOLIO_NOT_FOUND',
                        message: 'Portfolio not found.',
                    },
                });
            }

            console.error('Delete portfolio error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to delete portfolio.',
                },
            });
        }
    }
);

/**
 * POST /api/v1/portfolios/:id/publish
 * Publish a portfolio
 */
router.post(
    '/:id/publish',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            const portfolio = await portfolioService.publish(
                req.user!.id,
                req.params.id
            );

            return res.status(200).json({
                success: true,
                data: {
                    portfolio,
                },
                message: 'Portfolio published successfully.',
            });
        } catch (error) {
            if (
                error instanceof Error &&
                error.message === 'PORTFOLIO_NOT_FOUND'
            ) {
                return res.status(404).json({
                    success: false,
                    error: {
                        code: 'PORTFOLIO_NOT_FOUND',
                        message: 'Portfolio not found.',
                    },
                });
            }

            console.error('Publish portfolio error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to publish portfolio.',
                },
            });
        }
    }
);

/**
 * POST /api/v1/portfolios/:id/unpublish
 * Unpublish a portfolio
 */
router.post(
    '/:id/unpublish',
    authenticateJwt,
    async (req: AuthenticatedRequest, res: Response) => {
        try {
            const portfolio = await portfolioService.unpublish(
                req.user!.id,
                req.params.id
            );

            return res.status(200).json({
                success: true,
                data: {
                    portfolio,
                },
                message: 'Portfolio unpublished successfully.',
            });
        } catch (error) {
            if (
                error instanceof Error &&
                error.message === 'PORTFOLIO_NOT_FOUND'
            ) {
                return res.status(404).json({
                    success: false,
                    error: {
                        code: 'PORTFOLIO_NOT_FOUND',
                        message: 'Portfolio not found.',
                    },
                });
            }

            console.error('Unpublish portfolio error:', error);

            return res.status(500).json({
                success: false,
                error: {
                    code: 'INTERNAL_SERVER_ERROR',
                    message: 'Unable to unpublish portfolio.',
                },
            });
        }
    }
);

export default router;