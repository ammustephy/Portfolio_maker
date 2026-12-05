import prisma from '../../database/prisma';

export class IndustryService {
    async getAll() {
        return prisma.industry.findMany({
            orderBy: {
                name: 'asc',
            },
        });
    }

    async getById(id: string) {
        return prisma.industry.findUnique({
            where: {
                id,
            },
        });
    }

    async getWithTemplates(id: string) {
        return prisma.industry.findUnique({
            where: {
                id,
            },
            include: {
                templates: true,
            },
        });
    }
}