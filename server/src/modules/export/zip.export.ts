import { PassThrough } from 'stream';
import { ZipArchive } from 'archiver';

export interface ZipExportInput {
  portfolioId: string;
  slug: string;
  portfolioJson: {
    templateId: string;
    profile: {
      name: string;
      headline: string;
      bio: string;
      avatarUrl?: string;
    };
    skills?: {
      name: string;
      category?: string;
      level?: number;
    }[];
    projects?: {
      title: string;
      summary: string;
      technologies?: string[];
      demoUrl?: string;
      githubUrl?: string;
    }[];
    socialLinks?: {
      github?: string;
      linkedin?: string;
      twitter?: string;
    };
  };
}



export class ZipExportService {
  /**
   * Generates a real ZIP archive containing a standalone HTML portfolio.
   */
  public generateHtmlBundle(
    input: ZipExportInput,
  ): Promise<Buffer> {
    return new Promise((resolve, reject) => {
      const archive = new ZipArchive({
        zlib: { level: 9 },
      });

      const output = new PassThrough();
      const chunks: Buffer[] = [];

      output.on('data', (chunk: Buffer) => {
        chunks.push(chunk);
      });

      output.on('end', () => {
        resolve(Buffer.concat(chunks));
      });

      output.on('error', reject);
      archive.on('error', reject);

      archive.pipe(output);

      const {
        profile,
        skills = [],
        projects = [],
        socialLinks = {},
      } = input.portfolioJson;

      const escapeHtml = (value: string): string =>
        value
          .replace(/&/g, '&amp;')
          .replace(/</g, '&lt;')
          .replace(/>/g, '&gt;')
          .replace(/"/g, '&quot;')
          .replace(/'/g, '&#039;');

      const htmlContent = `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>${escapeHtml(profile.name)} - ${escapeHtml(profile.headline)}</title>

  <style>
    :root {
      --bg: #0B0D17;
      --card-bg: #141829;
      --accent-purple: #7C3AED;
      --accent-cyan: #06B6D4;
      --text: #F8FAFC;
      --text-muted: #94A3B8;
    }

    * {
      box-sizing: border-box;
    }

    body {
      margin: 0;
      font-family:
        system-ui,
        -apple-system,
        BlinkMacSystemFont,
        "Segoe UI",
        Roboto,
        sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.6;
    }

    .container {
      max-width: 1000px;
      margin: 0 auto;
      padding: 40px 20px;
    }

    .hero {
      text-align: center;
      padding: 60px 20px;
      background:
        linear-gradient(
          180deg,
          rgba(124, 58, 237, 0.1) 0%,
          transparent 100%
        );
      border-radius: 16px;
      margin-bottom: 40px;
    }

    .hero h1 {
      font-size: 3rem;
      margin: 0 0 10px;
      background:
        linear-gradient(
          90deg,
          var(--accent-purple),
          var(--accent-cyan)
        );
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .hero p {
      font-size: 1.25rem;
      color: var(--text-muted);
      max-width: 600px;
      margin: 0 auto;
    }

    .bio {
      margin-top: 16px;
      font-size: 1rem !important;
    }

    .section-title {
      font-size: 1.75rem;
      border-bottom: 2px solid var(--accent-purple);
      display: inline-block;
      padding-bottom: 6px;
      margin-bottom: 24px;
    }

    .grid {
      display: grid;
      grid-template-columns:
        repeat(auto-fit, minmax(280px, 1fr));
      gap: 20px;
      margin-bottom: 40px;
    }

    .card {
      background: var(--card-bg);
      border:
        1px solid rgba(255, 255, 255, 0.08);
      border-radius: 12px;
      padding: 20px;
    }

    .tag {
      display: inline-block;
      background:
        rgba(124, 58, 237, 0.2);
      color: #A78BFA;
      padding: 4px 10px;
      border-radius: 999px;
      font-size: 0.85rem;
      margin-right: 6px;
      margin-bottom: 6px;
    }

    .links {
      display: flex;
      justify-content: center;
      gap: 15px;
      flex-wrap: wrap;
      margin-top: 20px;
    }

    .links a {
      color: #A78BFA;
      text-decoration: none;
    }

    footer {
      text-align: center;
      padding: 30px;
      color: var(--text-muted);
      border-top:
        1px solid rgba(255, 255, 255, 0.05);
    }
  </style>
</head>

<body>
  <div class="container">

    <header class="hero">
      <h1>${escapeHtml(profile.name)}</h1>

      <p>
        ${escapeHtml(profile.headline)}
      </p>

      <p class="bio">
        ${escapeHtml(profile.bio)}
      </p>

      <div class="links">
        ${socialLinks.github
          ? `<a href="${escapeHtml(socialLinks.github)}" target="_blank">GitHub</a>`
          : ''
        }

        ${socialLinks.linkedin
          ? `<a href="${escapeHtml(socialLinks.linkedin)}" target="_blank">LinkedIn</a>`
          : ''
        }

        ${socialLinks.twitter
          ? `<a href="${escapeHtml(socialLinks.twitter)}" target="_blank">Twitter</a>`
          : ''
        }
      </div>
    </header>

    ${skills.length > 0
          ? `
    <h2 class="section-title">
      Core Competencies
    </h2>

    <div class="grid">
      ${skills
            .map(
              (skill) => `
        <div class="card">
          <h3>${escapeHtml(skill.name)}</h3>
          <p style="color: var(--text-muted);">
            ${escapeHtml(skill.category || 'Skill')}
          </p>
        </div>
      `,
            )
            .join('')}
    </div>
    `
          : ''
        }

    ${projects.length > 0
          ? `
    <h2 class="section-title">
      Featured Projects
    </h2>

    <div class="grid">
      ${projects
            .map(
              (project) => `
        <div class="card">
          <h3>${escapeHtml(project.title)}</h3>

          <p>
            ${escapeHtml(project.summary)}
          </p>

          <div>
            ${(project.technologies || [])
                  .map(
                    (technology) =>
                      `<span class="tag">${escapeHtml(technology)}</span>`,
                  )
                  .join('')}
          </div>

          ${project.demoUrl
                  ? `<p><a href="${escapeHtml(project.demoUrl)}" target="_blank">Live Demo</a></p>`
                  : ''
                }

          ${project.githubUrl
                  ? `<p><a href="${escapeHtml(project.githubUrl)}" target="_blank">GitHub</a></p>`
                  : ''
                }
        </div>
      `,
            )
            .join('')}
    </div>
    `
          : ''
        }

    <footer>
      <p>
        Generated with SHOWFOLIO Portfolio Platform
      </p>
    </footer>

  </div>
</body>
</html>`;

      const readme = `SHOWFOLIO Standalone Web Bundle

Portfolio: ${profile.name}
Slug: ${input.slug}

Open index.html in any modern web browser.
`;

      archive.append(htmlContent, {
        name: 'index.html',
      });

      archive.append(readme, {
        name: 'README.txt',
      });

      archive.finalize();
    });
  }
}