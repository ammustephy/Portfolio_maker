import { Router, Request, Response } from 'express';
import { TemplateService } from './template.service';

const router = Router();
const service = new TemplateService();

// GET /api/v1/templates
router.get('/', async (req: Request, res: Response) => {
    try {
        const templates = await service.getAll();

        res.status(200).json({
            success: true,
            data: {
                templates,
            },
            message: 'Templates retrieved successfully.',
        });
    } catch (error) {
        console.error('Get templates error:', error);

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve templates.',
            },
        });
    }
});

// GET /api/v1/templates/industry/:industryId
router.get('/industry/:industryId', async (req: Request, res: Response) => {
    try {
        const templates = await service.getByIndustry(req.params.industryId);

        res.status(200).json({
            success: true,
            data: {
                templates,
            },
            message: 'Templates retrieved successfully.',
        });
    } catch (error) {
        console.error('Get templates by industry error:', error);

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve templates.',
            },
        });
    }
});

// GET /api/v1/templates/:id
router.get('/:id', async (req: Request, res: Response) => {
    try {
        const template = await service.getById(req.params.id);

        if (!template) {
            res.status(404).json({
                success: false,
                error: {
                    code: 'TEMPLATE_NOT_FOUND',
                    message: 'Template not found.',
                },
            });
            return;
        }

        res.status(200).json({
            success: true,
            data: {
                template,
            },
            message: 'Template retrieved successfully.',
        });
    } catch (error) {
        console.error('Get template error:', error);

        res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Failed to retrieve template.',
            },
        });
    }
});

export default router;