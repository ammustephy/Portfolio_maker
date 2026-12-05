import { PortfolioPayload } from '../core/types/portfolio';

export class PortfolioApi {
  private baseUrl: string;
  private isDemoMode: boolean;

  constructor(
    baseUrl: string = 'http://localhost:5000/api/v1',
    isDemoMode: boolean = false
  ) {
    this.baseUrl = baseUrl;
    this.isDemoMode = isDemoMode;
  }

  /**
   * Fetches published portfolio snapshot from backend server.
   * Enforces status = PUBLISHED and isPaid = true.
   * Throws explicit error on failure in production (never silently exposes demo data).
   */
  public async fetchPublishedPortfolio(slug: string): Promise<PortfolioPayload> {
    try {
      const response = await fetch(`${this.baseUrl}/public/portfolios/${encodeURIComponent(slug)}`);

      if (!response.ok) {
        if (response.status === 404) {
          throw new Error('PORTFOLIO_NOT_FOUND: Portfolio is either in draft, unpaid, or does not exist.');
        }
        throw new Error(`SERVER_ERROR: HTTP status ${response.status}`);
      }

      const json = await response.json();
      return json.data as PortfolioPayload;
    } catch (err: any) {
      if (this.isDemoMode) {
        console.warn('Demo Mode active: Serving fallback preview portfolio for:', slug);
        return {
          slug,
          templateId: 'space_3d',
          profile: {
            name: 'Demo Portfolio Preview',
            headline: 'Systems Architect',
            bio: 'This is a sample preview portfolio displayed in demo mode.',
          },
          skills: [{ name: 'Flutter' }, { name: 'Node.js' }],
        };
      }
      // In production mode, rethrow to display explicit error page
      throw err;
    }
  }
}
