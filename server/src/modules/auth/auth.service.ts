import * as bcrypt from 'bcryptjs';
import * as jwt from 'jsonwebtoken';
import prisma from '../../database/prisma';
import { config } from '../../config/env';

export interface LoginInput {
    email: string;
    password: string;
}

export interface RegisterInput {
    name: string;
    email: string;
    password: string;
}

export class AuthService {
    async login(input: LoginInput) {
        const email = input.email.trim().toLowerCase();

        const user = await prisma.user.findUnique({
            where: {
                email,
            },
        });

        if (!user) {
            throw new Error('INVALID_CREDENTIALS');
        }

        const passwordValid = await bcrypt.compare(
            input.password,
            user.passwordHash
        );

        if (!passwordValid) {
            throw new Error('INVALID_CREDENTIALS');
        }

        const accessToken = jwt.sign(
            {
                id: user.id,
                email: user.email,
                role: user.role,
            },
            config.jwtSecret,
            {
                expiresIn: config.jwtAccessExpiresIn,
            }
        );

        return {
            user: {
                id: user.id,
                name: user.name,
                email: user.email,
                role: user.role,
            },
            accessToken,
        };
    }
    async register(input: RegisterInput) {
        const name = input.name.trim();
        const email = input.email.trim().toLowerCase();

        if (!name || !email || !input.password) {
            throw new Error('VALIDATION_ERROR');
        }

        if (input.password.length < 8) {
            throw new Error('PASSWORD_TOO_SHORT');
        }

        const existingUser = await prisma.user.findUnique({
            where: {
                email,
            },
        });

        if (existingUser) {
            throw new Error('EMAIL_ALREADY_EXISTS');
        }

        const passwordHash = await bcrypt.hash(input.password, 12);

        const user = await prisma.user.create({
            data: {
                name,
                email,
                passwordHash,
                role: 'USER',
            },
        });

        const accessToken = jwt.sign(
            {
                id: user.id,
                email: user.email,
                role: user.role,
            },
            config.jwtSecret,
            {
                expiresIn: config.jwtAccessExpiresIn,
            }
        );

        return {
            user: {
                id: user.id,
                name: user.name,
                email: user.email,
                role: user.role,
            },
            accessToken,
        };
    }
}