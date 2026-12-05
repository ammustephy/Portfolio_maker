import { PortfolioPayload } from '../../core/types/portfolio';

export class Modern2dRenderer {
  public render(container: HTMLElement, data: PortfolioPayload): void {
    const { profile, skills = [], projects = [], experience = [] } = data;

    container.innerHTML = `
      <div style="max-width: 1000px; margin: 0 auto; padding: 40px 20px;">
        <header style="text-align: center; padding: 60px 20px; background: linear-gradient(180deg, rgba(124, 58, 237, 0.15) 0%, transparent 100%); border-radius: 20px; margin-bottom: 40px;">
          <h1 style="font-size: 3.2rem; margin: 0 0 12px; background: linear-gradient(90deg, #7C3AED, #06B6D4); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">
            ${profile.name}
          </h1>
          <p style="font-size: 1.4rem; color: #94A3B8; margin: 0 0 20px;">${profile.headline}</p>
          <p style="font-size: 1.1rem; color: #CBD5E1; max-width: 700px; margin: 0 auto;">${profile.bio}</p>
        </header>

        <section style="margin-bottom: 50px;">
          <h2 style="font-size: 1.8rem; border-bottom: 2px solid #7C3AED; display: inline-block; padding-bottom: 6px; margin-bottom: 24px; color: #F8FAFC;">
            Core Skills
          </h2>
          <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px;">
            ${skills
              .map(
                (s) => `
              <div style="background: #141829; border: 1px solid rgba(255,255,255,0.08); border-radius: 12px; padding: 18px;">
                <h3 style="margin: 0 0 6px; color: #F8FAFC;">${s.name}</h3>
                <span style="color: #94A3B8; font-size: 0.9rem;">${s.category || 'Competency'}</span>
              </div>
            `
              )
              .join('')}
          </div>
        </section>

        <section style="margin-bottom: 50px;">
          <h2 style="font-size: 1.8rem; border-bottom: 2px solid #7C3AED; display: inline-block; padding-bottom: 6px; margin-bottom: 24px; color: #F8FAFC;">
            Featured Projects
          </h2>
          <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 20px;">
            ${projects
              .map(
                (p) => `
              <div style="background: #141829; border: 1px solid rgba(255,255,255,0.08); border-radius: 16px; padding: 24px;">
                <h3 style="margin: 0 0 10px; color: #F8FAFC;">${p.title}</h3>
                <p style="color: #94A3B8; margin-bottom: 16px;">${p.summary}</p>
                <div>
                  ${(p.technologies || []).map((t) => `<span style="background: rgba(124,58,237,0.2); color: #A78BFA; padding: 4px 10px; border-radius: 999px; font-size: 0.85rem; margin-right: 6px;">${t}</span>`).join('')}
                </div>
              </div>
            `
              )
              .join('')}
          </div>
        </section>
      </div>
    `;
  }
}
