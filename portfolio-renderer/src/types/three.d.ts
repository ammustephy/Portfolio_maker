declare module 'three' {
  export class Scene {
    add(...object: any[]): this;
  }

  export class PerspectiveCamera {
    constructor(fov?: number, aspect?: number, near?: number, far?: number);
    position: { x: number; y: number; z: number };
    aspect: number;
    updateProjectionMatrix(): void;
  }

  export class WebGLRenderer {
    constructor(parameters?: { canvas?: HTMLCanvasElement; alpha?: boolean; antialias?: boolean });
    setSize(width: number, height: number, updateStyle?: boolean): void;
    setPixelRatio(value: number): void;
    render(scene: Scene, camera: PerspectiveCamera): void;
  }

  export class BufferAttribute {
    constructor(array: ArrayLike<number>, itemSize: number);
  }

  export class BufferGeometry {
    setAttribute(name: string, attribute: BufferAttribute): this;
  }

  export class PointsMaterial {
    constructor(parameters?: { size?: number; color?: number | string; transparent?: boolean; opacity?: number });
  }

  export class Points {
    constructor(geometry?: BufferGeometry, material?: PointsMaterial);
    rotation: { x: number; y: number; z: number };
  }

  export class AmbientLight {
    constructor(color?: number | string, intensity?: number);
  }

  export class PointLight {
    constructor(color?: number | string, intensity?: number, distance?: number, decay?: number);
    position: { set(x: number, y: number, z: number): void };
  }
}
