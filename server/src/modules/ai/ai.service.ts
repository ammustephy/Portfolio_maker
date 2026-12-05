
import { GoogleGenAI, Type } from '@google/genai';
import { PortfolioSchema, Portfolio } from './schemas/portfolio.schema';

export interface GeneratePortfolioPromptInput {
  name: string;
  title: string;
  bio: string;
  skills: string[];
  industry: string;
  template: string;
  projects?: any[];
}

export class AIService {
  private readonly ai: GoogleGenAI;

  constructor() {
    const apiKey = process.env.AI_API_KEY;

    if (!apiKey) {
      throw new Error(
        'AI_API_KEY is not configured in the environment.'
      );
    }

    this.ai = new GoogleGenAI({
      apiKey,
    });
  }

  /**
   * Generates a structured portfolio using Gemini.
   *
   * Flow:
   * Input → Gemini structured JSON → JSON.parse → Zod validation → Portfolio
   */
  public async generatePortfolioContent(
    input: GeneratePortfolioPromptInput
  ): Promise<Portfolio> {
    const systemPrompt = `
You are an expert professional portfolio and resume copywriter.

Transform the user's provided professional information into
high-quality portfolio content.

IMPORTANT RULES:

1. NEVER invent employers, companies, projects, clients, awards,
   certifications, metrics, revenue figures, user counts, or
   achievements that were not provided by the user.

2. Improve grammar, clarity, professionalism, and presentation.

3. Preserve the factual meaning of the user's information.

4. Do not create fake URLs.

5. If a URL was not provided, omit that optional URL field.

6. Do not create fake work experience.

7. Do not create fake projects.

8. Skill levels must be realistic values between 0 and 100.

9. Return only the requested structured JSON.

10. Do not return Markdown.

11. Do not wrap the response inside code fences.
`;

    const userPrompt = `
Create a professional portfolio using the following user information.

Name:
${input.name}

Professional Title:
${input.title}

Bio:
${input.bio}

Skills:
${JSON.stringify(input.skills)}

Industry:
${input.industry}

Selected Template:
${input.template}

Existing Projects:
${JSON.stringify(input.projects ?? [])}

Use the selected template ID exactly as provided.

The portfolio should be professional, concise, recruiter-friendly,
and suitable for a public personal portfolio website.
`;

    const response = await this.ai.models.generateContent({
      model: 'gemini-3.5-flash',

      contents: `${systemPrompt}\n\n${userPrompt}`,

      config: {
        responseMimeType: 'application/json',

        responseSchema: {
          type: Type.OBJECT,

          properties: {
            version: {
              type: Type.STRING,
            },

            templateId: {
              type: Type.STRING,
            },

            industry: {
              type: Type.STRING,
            },

            profile: {
              type: Type.OBJECT,

              properties: {
                name: {
                  type: Type.STRING,
                },

                headline: {
                  type: Type.STRING,
                },

                bio: {
                  type: Type.STRING,
                },

                status: {
                  type: Type.STRING,
                },

                avatarUrl: {
                  type: Type.STRING,
                },
              },

              required: [
                'name',
                'headline',
                'bio',
              ],
            },

            skills: {
              type: Type.ARRAY,

              items: {
                type: Type.OBJECT,

                properties: {
                  name: {
                    type: Type.STRING,
                  },

                  category: {
                    type: Type.STRING,
                  },

                  level: {
                    type: Type.NUMBER,
                  },
                },

                required: [
                  'name',
                  'category',
                  'level',
                ],
              },
            },

            projects: {
              type: Type.ARRAY,

              items: {
                type: Type.OBJECT,

                properties: {
                  id: {
                    type: Type.STRING,
                  },

                  title: {
                    type: Type.STRING,
                  },

                  summary: {
                    type: Type.STRING,
                  },

                  technologies: {
                    type: Type.ARRAY,

                    items: {
                      type: Type.STRING,
                    },
                  },

                  demoUrl: {
                    type: Type.STRING,
                  },

                  githubUrl: {
                    type: Type.STRING,
                  },

                  media: {
                    type: Type.ARRAY,

                    items: {
                      type: Type.OBJECT,

                      properties: {
                        type: {
                          type: Type.STRING,
                        },

                        url: {
                          type: Type.STRING,
                        },
                      },

                      required: [
                        'type',
                        'url',
                      ],
                    },
                  },
                },

                required: [
                  'id',
                  'title',
                  'summary',
                  'technologies',
                ],
              },
            },

            experience: {
              type: Type.ARRAY,

              items: {
                type: Type.OBJECT,

                properties: {
                  company: {
                    type: Type.STRING,
                  },

                  role: {
                    type: Type.STRING,
                  },

                  period: {
                    type: Type.STRING,
                  },

                  achievements: {
                    type: Type.ARRAY,

                    items: {
                      type: Type.STRING,
                    },
                  },
                },

                required: [
                  'company',
                  'role',
                  'period',
                  'achievements',
                ],
              },
            },

            socialLinks: {
              type: Type.OBJECT,

              properties: {
                github: {
                  type: Type.STRING,
                },

                linkedin: {
                  type: Type.STRING,
                },
              },
            },
          },

          required: [
            'version',
            'templateId',
            'industry',
            'profile',
            'skills',
            'projects',
            'experience',
            'socialLinks',
          ],
        },
      },
    });

    const responseText = response.text;

    if (!responseText) {
      throw new Error(
        'Gemini returned an empty response.'
      );
    }

    let parsedJson: unknown;

    try {
      parsedJson = JSON.parse(responseText);
    } catch (error) {
      throw new Error(
        `Gemini returned invalid JSON: ${error instanceof Error
          ? error.message
          : 'Unknown JSON parsing error'
        }`
      );
    }

    const validationResult =
      PortfolioSchema.safeParse(parsedJson);

    if (!validationResult.success) {
      console.error(
        'Gemini portfolio schema validation failed:',
        validationResult.error.issues
      );

      throw new Error(
        'Gemini returned portfolio data that failed application validation.'
      );
    }

    return validationResult.data;
  }
}

