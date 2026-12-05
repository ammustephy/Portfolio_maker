import { PortfolioPayload } from './types/portfolio';
import { Modern2dRenderer } from '../templates/modern2d/modern2d-renderer';
import { Space3dRenderer } from '../templates/space3d/space3d-renderer';

export class TemplateResolver {
  /**
   * Resolves templateId to appropriate renderer implementation.
   * Decouples backend JSON payload from frontend WebGL / 2D rendering logic.
   */
  public renderPortfolio(
    templateId: string,
    canvas: HTMLCanvasElement,
    container: HTMLElement,
    data: PortfolioPayload
  ): void {
    console.log(`🚀 Resolving Template Engine for templateId: [${templateId}]`);

    switch (templateId.toLowerCase()) {
      case 'space_3d':
      case 'space3d':
      case '3d_space':
        const spaceRenderer = new Space3dRenderer();
        spaceRenderer.render(canvas, container, data);
        break;

      case 'modern_2d':
      case 'modern2d':
      case 'terminal':
      case 'glass_3d':
      default:
        const modern2dRenderer = new Modern2dRenderer();
        modern2dRenderer.render(container, data);
        break;
    }
  }
}
