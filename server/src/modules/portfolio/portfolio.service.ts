import prisma from '../../database/prisma';

export interface CreatePortfolioInput {
    userId: string;
    slug: string;
    industryId: string;
    templateId: string;
    contentJson: unknown;
}

export interface UpdatePortfolioInput {
    slug?: string;
    industryId?: string;
    templateId?: string;
    contentJson?: unknown;
}

export class PortfolioService {
    async create(input: CreatePortfolioInput) {
        const industry = await prisma.industry.findUnique({
            where: {
                id: input.industryId,
            },
        });

        if (!industry) {
            throw new Error('INDUSTRY_NOT_FOUND');
        }

        const template = await prisma.template.findUnique({
            where: {
                id: input.templateId,
            },
        });

        if (!template) {
            throw new Error('TEMPLATE_NOT_FOUND');
        }

        if (template.industryId !== input.industryId) {
            throw new Error('TEMPLATE_INDUSTRY_MISMATCH');
        }

        const existingSlug = await prisma.portfolio.findUnique({
            where: {
                slug: input.slug,
            },
        });

        if (existingSlug) {
            throw new Error('SLUG_ALREADY_EXISTS');
        }

        const portfolio = await prisma.portfolio.create({
            data: {
                userId: input.userId,
                slug: input.slug,
                industryId: input.industryId,
                templateId: input.templateId,
                contentJson: input.contentJson as any,
                status: 'DRAFT',
                isPaid: false,
            },
        });

        return portfolio;
    }

    async getMyPortfolios(userId: string) {
        return prisma.portfolio.findMany({
            where: {
                userId,
            },
            orderBy: {
                createdAt: 'desc',
            },
        });
    }

    async getById(userId: string, portfolioId: string) {
        return prisma.portfolio.findFirst({
            where: {
                id: portfolioId,
                userId,
            },
        });
    }

    async update(
        userId: string,
        portfolioId: string,
        input: UpdatePortfolioInput
    ) {
        const existingPortfolio = await prisma.portfolio.findFirst({
            where: {
                id: portfolioId,
                userId,
            },
        });

        if (!existingPortfolio) {
            throw new Error('PORTFOLIO_NOT_FOUND');
        }

        const industryId = input.industryId ?? existingPortfolio.industryId;
        const templateId = input.templateId ?? existingPortfolio.templateId;

        const industry = await prisma.industry.findUnique({
            where: {
                id: industryId,
            },
        });

        if (!industry) {
            throw new Error('INDUSTRY_NOT_FOUND');
        }

        const template = await prisma.template.findUnique({
            where: {
                id: templateId,
            },
        });

        if (!template) {
            throw new Error('TEMPLATE_NOT_FOUND');
        }

        if (template.industryId !== industryId) {
            throw new Error('TEMPLATE_INDUSTRY_MISMATCH');
        }

        if (input.slug !== undefined && input.slug !== existingPortfolio.slug) {
            const existingSlug = await prisma.portfolio.findUnique({
                where: {
                    slug: input.slug,
                },
            });

            if (existingSlug) {
                throw new Error('SLUG_ALREADY_EXISTS');
            }
        }

        return prisma.portfolio.update({
            where: {
                id: portfolioId,
            },
            data: {
                ...(input.slug !== undefined && {
                    slug: input.slug,
                }),
                ...(input.industryId !== undefined && {
                    industryId: input.industryId,
                }),
                ...(input.templateId !== undefined && {
                    templateId: input.templateId,
                }),
                ...(input.contentJson !== undefined && {
                    contentJson: input.contentJson as any,
                }),
            },
        });
    }

    async delete(userId: string, portfolioId: string) {
        const existingPortfolio = await prisma.portfolio.findFirst({
            where: {
                id: portfolioId,
                userId,
            },
        });

        if (!existingPortfolio) {
            throw new Error('PORTFOLIO_NOT_FOUND');
        }

        return prisma.portfolio.delete({
            where: {
                id: portfolioId,
            },
        });
    }

    async publish(userId: string, portfolioId: string) {
        const existingPortfolio = await prisma.portfolio.findFirst({
            where: {
                id: portfolioId,
                userId,
            },
        });

        if (!existingPortfolio) {
            throw new Error('PORTFOLIO_NOT_FOUND');
        }

        return prisma.portfolio.update({
            where: {
                id: portfolioId,
            },
            data: {
                status: 'PUBLISHED',
            },
        });
    }

    async unpublish(userId: string, portfolioId: string) {
        const existingPortfolio = await prisma.portfolio.findFirst({
            where: {
                id: portfolioId,
                userId,
            },
        });

        if (!existingPortfolio) {
            throw new Error('PORTFOLIO_NOT_FOUND');
        }

        return prisma.portfolio.update({
            where: {
                id: portfolioId,
            },
            data: {
                status: 'UNPUBLISHED',
            },
        });
    }
}