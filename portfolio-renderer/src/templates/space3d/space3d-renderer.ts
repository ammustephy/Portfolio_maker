/// <reference path="../../types/three.d.ts" />
import * as THREE from 'three';
import { PortfolioPayload } from '../../core/types/portfolio';

export class Space3dRenderer {
  private scene!: THREE.Scene;
  private camera!: THREE.PerspectiveCamera;
  private renderer!: THREE.WebGLRenderer;
  private particles!: THREE.Points;

  public render(canvas: HTMLCanvasElement, container: HTMLElement, data: PortfolioPayload): void {
    this.initThreeJs(canvas);
    this.renderOverlay(container, data);
    this.animate();
  }

  private initThreeJs(canvas: HTMLCanvasElement): void {
    this.scene = new THREE.Scene();
    this.camera = new THREE.PerspectiveCamera(
      75,
      window.innerWidth / window.innerHeight,
      0.1,
      1000
    );
    this.camera.position.z = 30;

    this.renderer = new THREE.WebGLRenderer({ canvas, alpha: true, antialias: true });
    this.renderer.setSize(window.innerWidth, window.innerHeight);
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));

    // Particle Starfield Scene Setup
    const particlesCount = 1500;
    const posArray = new Float32Array(particlesCount * 3);

    for (let i = 0; i < particlesCount * 3; i++) {
      posArray[i] = (Math.random() - 0.5) * 100;
    }

    const particlesGeometry = new THREE.BufferGeometry();
    particlesGeometry.setAttribute('position', new THREE.BufferAttribute(posArray, 3));

    const particlesMaterial = new THREE.PointsMaterial({
      size: 0.15,
      color: 0x7c3aed,
      transparent: true,
      opacity: 0.8,
    });

    this.particles = new THREE.Points(particlesGeometry, particlesMaterial);
    this.scene.add(this.particles);

    // Ambient & Point Lighting
    const ambientLight = new THREE.AmbientLight(0xffffff, 0.6);
    const pointLight = new THREE.PointLight(0x06b6d4, 2);
    pointLight.position.set(20, 20, 20);

    this.scene.add(ambientLight, pointLight);

    window.addEventListener('resize', () => {
      this.camera.aspect = window.innerWidth / window.innerHeight;
      this.camera.updateProjectionMatrix();
      this.renderer.setSize(window.innerWidth, window.innerHeight);
    });
  }

  private animate = (): void => {
    requestAnimationFrame(this.animate);
    if (this.particles) {
      this.particles.rotation.y += 0.001;
      this.particles.rotation.x += 0.0005;
    }
    this.renderer.render(this.scene, this.camera);
  };

  private renderOverlay(container: HTMLElement, data: PortfolioPayload): void {
    const { profile, skills = [], projects = [] } = data;

    container.innerHTML = `
      <div style="max-width: 1100px; margin: 0 auto; padding: 60px 20px;">
        <div style="background: rgba(20, 24, 41, 0.7); backdrop-filter: blur(16px); border: 1px solid rgba(124, 58, 237, 0.3); border-radius: 24px; padding: 48px; text-align: center; margin-bottom: 40px; box-shadow: 0 0 40px rgba(124, 58, 237, 0.2);">
          <h1 style="font-size: 3.5rem; margin: 0 0 12px; background: linear-gradient(90deg, #A78BFA, #38BDF8); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">
            ${profile.name}
          </h1>
          <p style="font-size: 1.5rem; color: #94A3B8; margin-bottom: 20px;">${profile.headline}</p>
          <p style="font-size: 1.1rem; color: #E2E8F0; max-width: 700px; margin: 0 auto; line-height: 1.7;">${profile.bio}</p>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 20px; margin-bottom: 40px;">
          ${skills
            .map(
              (s) => `
            <div style="background: rgba(15, 23, 42, 0.8); backdrop-filter: blur(12px); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 16px; padding: 20px; text-align: center;">
              <h3 style="margin: 0 0 8px; color: #F8FAFC;">${s.name}</h3>
              <div style="height: 6px; background: rgba(255,255,255,0.1); border-radius: 3px; overflow: hidden;">
                <div style="width: ${s.level || 90}%; height: 100%; background: linear-gradient(90deg, #7C3AED, #06B6D4);"></div>
              </div>
            </div>
          `
            )
            .join('')}
        </div>
      </div>
    `;
  }
}
