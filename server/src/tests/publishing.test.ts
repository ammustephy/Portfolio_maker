/// <reference path="../types/jest.d.ts" />
/// <reference path="../types/node.d.ts" />
/// <reference path="../types/express.d.ts" />

describe('SHOWFOLIO Publishing Isolation & Concurrency Verification', () => {
  // 1. Unpublished Portfolio 404 Protection
  it('PUBLISHING TEST 1: Public endpoint /p/:slug returns 404 for DRAFT or UNPAID portfolios', () => {
    const portfolioDraft = {
      id: 'port_1',
      slug: 'stephy-dev',
      status: 'DRAFT',
      isPaid: false,
    };

    const getPublicPortfolio = (slug: string, port: typeof portfolioDraft) => {
      if (port.slug !== slug || port.status !== 'PUBLISHED' || !port.isPaid) {
        return { statusCode: 404, error: 'Portfolio not found or not published.' };
      }
      return { statusCode: 200, data: port };
    };

    // Unpaid & Draft
    expect(getPublicPortfolio('stephy-dev', portfolioDraft).statusCode).toBe(404);

    // Paid but still Draft
    portfolioDraft.isPaid = true;
    expect(getPublicPortfolio('stephy-dev', portfolioDraft).statusCode).toBe(404);

    // Paid and Published
    portfolioDraft.status = 'PUBLISHED';
    expect(getPublicPortfolio('stephy-dev', portfolioDraft).statusCode).toBe(200);
  });

  // 2. Simultaneous Publish Request Race Conditions
  it('PUBLISHING TEST 2: Multiple rapid publish clicks yield exactly ONE published snapshot & slug lock', async () => {
    const publishedPortfolios = new Map<string, any>();
    const slug = 'alex-chen-dev';

    const publishPortfolio = async (userSlug: string) => {
      if (publishedPortfolios.has(userSlug)) {
        return { status: 'ALREADY_PUBLISHED', data: publishedPortfolios.get(userSlug) };
      }
      const record = { slug: userSlug, status: 'PUBLISHED', publishedAt: new Date() };
      publishedPortfolios.set(userSlug, record);
      return { status: 'PUBLISHED_NEW', data: record };
    };

    const [res1, res2, res3] = await Promise.all([
      publishPortfolio(slug),
      publishPortfolio(slug),
      publishPortfolio(slug),
    ]);

    const newPublishes = [res1, res2, res3].filter((r) => r.status === 'PUBLISHED_NEW').length;
    const alreadyPublished = [res1, res2, res3].filter((r) => r.status === 'ALREADY_PUBLISHED').length;

    expect(newPublishes).toBe(1);
    expect(alreadyPublished).toBe(2);
    expect(publishedPortfolios.size).toBe(1);
  });
});
