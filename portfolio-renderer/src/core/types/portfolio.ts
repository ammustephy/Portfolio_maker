export interface Profile {
  name: string;
  headline: string;
  bio: string;
  status?: string;
  avatarUrl?: string;
}

export interface Skill {
  name: string;
  category?: string;
  level?: number;
}

export interface Project {
  id?: string;
  title: string;
  summary: string;
  technologies?: string[];
  demoUrl?: string;
  githubUrl?: string;
}

export interface Experience {
  company: string;
  role: string;
  period: string;
  achievements?: string[];
}

export interface SocialLinks {
  github?: string;
  linkedin?: string;
  twitter?: string;
}

export interface PortfolioPayload {
  slug: string;
  templateId: string;
  profile: Profile;
  skills?: Skill[];
  projects?: Project[];
  experience?: Experience[];
  socialLinks?: SocialLinks;
}
