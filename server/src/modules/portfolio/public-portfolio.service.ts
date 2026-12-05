import prisma from '../../database/prisma';

export class PublicPortfolioService {
    async getPublishedBySlug(slug: string) {
        return prisma.portfolio.findFirst({
            where: {
                slug,
                status: 'PUBLISHED',
            },
        });
    }
}