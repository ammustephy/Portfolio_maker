import { Router, Request, Response } from 'express';
import { PublicPortfolioService } from './public-portfolio.service';

const router = Router();
const service = new PublicPortfolioService();

router.get('/:slug', async (req: Request, res: Response) => {
    try {
        const slug = req.params.slug.trim();

        if (!slug) {
            return res.status(400).json({
                success: false,
                error: {
                    code: 'VALIDATION_ERROR',
                    message: 'Portfolio slug is required.',
                },
            });
        }

        const portfolio = await service.getPublishedBySlug(slug);

        if (!portfolio) {
            return res.status(404).json({
                success: false,
                error: {
                    code: 'PORTFOLIO_NOT_FOUND',
                    message: 'Published portfolio not found.',
                },
            });
        }

        return res.status(200).json({
            success: true,
            data: {
                id: portfolio.id,
                slug: portfolio.slug,
                industryId: portfolio.industryId,
                templateId: portfolio.templateId,
                status: portfolio.status,
                contentJson: portfolio.contentJson,
                createdAt: portfolio.createdAt,
                updatedAt: portfolio.updatedAt,
            },
            message: 'Public portfolio retrieved successfully.',
        });
    } catch (error) {
        console.error('Get public portfolio error:', error);

        return res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve public portfolio.',
            },
        });
    }
});

export default router;