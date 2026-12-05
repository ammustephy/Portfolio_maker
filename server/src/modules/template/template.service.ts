import prisma from '../../database/prisma';

export class TemplateService {
    async getAll() {
        return prisma.template.findMany({
            orderBy: {
                title: 'asc',
            },
        });
    }

    async getById(id: string) {
        return prisma.template.findUnique({
            where: {
                id,
            },
        });
    }

    async getByIndustry(industryId: string) {
        return prisma.template.findMany({
            where: {
                industryId,
            },
            orderBy: {
                title: 'asc',
            },
        });
    }
}