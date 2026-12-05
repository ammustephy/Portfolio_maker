import { PortfolioApi } from './api/portfolio-api';
import { TemplateResolver } from './core/template-resolver';

async function bootstrapRenderer() {
  const urlParams = new URLSearchParams(window.location.search);
  const pathParts = window.location.pathname.split('/');
  const rawSlug = urlParams.get('p') || pathParts[pathParts.length - 1];

  const canvas = document.getElementById('webgl-canvas') as HTMLCanvasElement;
  const contentRoot = document.getElementById('content-root') as HTMLElement;

  if (!canvas || !contentRoot) {
    return;
  }

  // Security Sanitization: Sanitize URL slug to prevent XSS and Path Traversal
  const slug = (rawSlug || 'stephy-dev')
    .replace(/[^a-zA-Z0-9_-]/g, '')
    .substring(0, 60);

  try {
    const portfolioApi = new PortfolioApi();
    const portfolioData = await portfolioApi.fetchPublishedPortfolio(slug);

    const resolver = new TemplateResolver();
    resolver.renderPortfolio(portfolioData.templateId || 'space_3d', canvas, contentRoot, portfolioData);
  } catch (err: any) {
    // Render clean, non-revealing error UI
    canvas.style.display = 'none';
    contentRoot.innerHTML = `
      <div style="min-height: 100vh; display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; padding: 20px; background: #0B0D17;">
        <div style="font-size: 5rem; font-weight: 800; background: linear-gradient(90deg, #EF4444, #F59E0B); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">404</div>
        <h1 style="font-size: 2rem; color: #F8FAFC; margin: 10px 0;">Portfolio Not Available</h1>
        <p style="color: #94A3B8; max-width: 450px; line-height: 1.6; margin-bottom: 24px;">
          The requested portfolio is either in draft mode, requires publication, or does not exist.
        </p>
        <a href="https://showfolio.com" style="background: #7C3AED; color: white; padding: 12px 24px; border-radius: 999px; text-decoration: none; font-weight: 600;">
          Create Your Portfolio on SHOWFOLIO
        </a>
      </div>
    `;
  }
}

document.addEventListener('DOMContentLoaded', bootstrapRenderer);
