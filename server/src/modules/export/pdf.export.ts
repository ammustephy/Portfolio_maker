import PDFDocument from 'pdfkit';

export interface PdfExportInput {
  portfolioId: string;
  portfolioJson: {
    name?: string;
    title?: string;
    bio?: string;
    email?: string;

    profile?: {
      name?: string;
      headline?: string;
      bio?: string;
      email?: string;
    };

    skills?: {
      name: string;
    }[];

    experience?: {
      company: string;
      role: string;
      period: string;
      achievements: string[];
    }[];

    projects?: {
      title: string;
      summary: string;
    }[];
  };
}

export class PdfExportService {
  /**
   * Generates an ATS-friendly PDF resume.
   *
   * Supports both:
   * 1. Current portfolio JSON:
   *    { name, title, bio }
   *
   * 2. Structured portfolio JSON:
   *    { profile: { name, headline, bio } }
   */
  public generateResumePdf(
    input: PdfExportInput,
  ): Promise<Buffer> {
    return new Promise((resolve, reject) => {
      try {
        const {
          portfolioJson,
        } = input;

        // Support both portfolio JSON structures.
        const name =
          portfolioJson.profile?.name ||
          portfolioJson.name ||
          'Portfolio Owner';

        const headline =
          portfolioJson.profile?.headline ||
          portfolioJson.title ||
          'Professional';

        const bio =
          portfolioJson.profile?.bio ||
          portfolioJson.bio ||
          '';

        const email =
          portfolioJson.profile?.email ||
          portfolioJson.email;

        const skills = portfolioJson.skills || [];
        const experience = portfolioJson.experience || [];
        const projects = portfolioJson.projects || [];

        const doc = new PDFDocument({
          size: 'A4',
          margin: 50,
          info: {
            Title: `${name} - Professional Resume`,
            Author: name,
            Subject: headline,
            Creator: 'SHOWFOLIO AI Resume Builder',
          },
        });

        const chunks: Buffer[] = [];

        doc.on('data', (chunk: Buffer) => {
          chunks.push(chunk);
        });

        doc.on('end', () => {
          resolve(Buffer.concat(chunks));
        });

        doc.on('error', reject);

        // =========================
        // Header
        // =========================

        doc
          .fontSize(24)
          .font('Helvetica-Bold')
          .text(name);

        doc
          .moveDown(0.3)
          .fontSize(13)
          .font('Helvetica')
          .text(headline);

        if (email) {
          doc
            .moveDown(0.2)
            .fontSize(10)
            .text(email);
        }

        // =========================
        // Professional Summary
        // =========================

        if (bio) {
          doc.moveDown(1);

          doc
            .fontSize(16)
            .font('Helvetica-Bold')
            .text('Professional Summary');

          doc
            .moveDown(0.3)
            .fontSize(10)
            .font('Helvetica')
            .text(bio);
        }

        // =========================
        // Skills
        // =========================

        if (skills.length > 0) {
          doc.moveDown(1);

          doc
            .fontSize(16)
            .font('Helvetica-Bold')
            .text('Skills');

          doc
            .moveDown(0.3)
            .fontSize(10)
            .font('Helvetica')
            .text(
              skills
                .map((skill) => skill.name)
                .filter(Boolean)
                .join(' • '),
            );
        }

        // =========================
        // Experience
        // =========================

        if (experience.length > 0) {
          doc.moveDown(1);

          doc
            .fontSize(16)
            .font('Helvetica-Bold')
            .text('Experience');

          for (const exp of experience) {
            doc.moveDown(0.5);

            doc
              .fontSize(11)
              .font('Helvetica-Bold')
              .text(`${exp.role} — ${exp.company}`);

            if (exp.period) {
              doc
                .fontSize(9)
                .font('Helvetica-Oblique')
                .text(exp.period);
            }

            for (const achievement of exp.achievements || []) {
              doc
                .moveDown(0.2)
                .fontSize(10)
                .font('Helvetica')
                .text(`• ${achievement}`);
            }
          }
        }

        // =========================
        // Projects
        // =========================

        if (projects.length > 0) {
          doc.moveDown(1);

          doc
            .fontSize(16)
            .font('Helvetica-Bold')
            .text('Projects');

          for (const project of projects) {
            doc.moveDown(0.5);

            doc
              .fontSize(11)
              .font('Helvetica-Bold')
              .text(project.title);

            if (project.summary) {
              doc
                .moveDown(0.2)
                .fontSize(10)
                .font('Helvetica')
                .text(project.summary);
            }
          }
        }

        // Finish PDF.
        doc.end();
      } catch (error) {
        reject(error);
      }
    });
  }
}