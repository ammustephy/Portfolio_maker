import { z } from 'zod';

export const PortfolioSchema = z.object({
    version: z.string(),

    templateId: z.string(),

    industry: z.string(),

    profile: z.object({
        name: z.string(),
        headline: z.string(),
        bio: z.string(),
        status: z.string().optional(),
        avatarUrl: z.string().url().optional(),
    }),

    skills: z.array(
        z.object({
            name: z.string(),
            category: z.string(),
            level: z.number().min(0).max(100),
        })
    ),

    projects: z.array(
        z.object({
            id: z.string(),
            title: z.string(),
            summary: z.string(),
            technologies: z.array(z.string()),
            demoUrl: z.string().url().optional(),
            githubUrl: z.string().url().optional(),
            media: z
                .array(
                    z.object({
                        type: z.string(),
                        url: z.string().url(),
                    })
                )
                .optional(),
        })
    ),

    experience: z.array(
        z.object({
            company: z.string(),
            role: z.string(),
            period: z.string(),
            achievements: z.array(z.string()),
        })
    ),

    socialLinks: z.object({
        github: z.string().url().optional(),
        linkedin: z.string().url().optional(),
    }),
});

export type Portfolio = z.infer<typeof PortfolioSchema>;