import { Router, Request, Response } from 'express';
import { IndustryService } from './industry.service';

const router = Router();
const service = new IndustryService();

// GET /api/v1/industries
router.get('/', async (req: Request, res: Response) => {
    try {
        const industries = await service.getAll();

        res.status(200).json({
            success: true,
            data: {
                industries,
            },
            message: 'Industries retrieved successfully.',
        });
    } catch (error) {
        console.error('Get industries error:', error);

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve industries.',
            },
        });
    }
});

// GET /api/v1/industries/:id
router.get('/:id', async (req: Request, res: Response) => {
    try {
        const industry = await service.getById(req.params.id);

        if (!industry) {
            res.status(404).json({
                success: false,
                error: {
                    code: 'INDUSTRY_NOT_FOUND',
                    message: 'Industry not found.',
                },
            });
            return;
        }

        res.status(200).json({
            success: true,
            data: {
                industry,
            },
            message: 'Industry retrieved successfully.',
        });
    } catch (error) {
        console.error('Get industry error:', error);

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve industry.',
            },
        });
    }
});

// GET /api/v1/industries/:id/templates
router.get('/:id/templates', async (req: Request, res: Response) => {
    try {
        const industry = await service.getWithTemplates(req.params.id);

        if (!industry) {
            res.status(404).json({
                success: false,
                error: {
                    code: 'INDUSTRY_NOT_FOUND',
                    message: 'Industry not found.',
                },
            });
            return;
        }

        res.status(200).json({
            success: true,
            data: {
                industry: {
                    id: industry.id,
                    name: industry.name,
                    category: industry.category,
                    icon: industry.icon,
                    description: industry.description,
                },
                templates: industry.templates,
            },
            message: 'Industry templates retrieved successfully.',
        });
    } catch (error) {
        console.error('Get industry templates error:', error);

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve industry templates.',
            },
        });
    }
});

export default router;