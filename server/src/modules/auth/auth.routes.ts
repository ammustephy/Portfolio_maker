import Router, { Request, Response } from 'express';
import { AuthService } from './auth.service';
import { authenticateJwt, AuthenticatedRequest } from '../../middleware/auth.middleware';

const router = Router();

const authService = new AuthService();

router.post('/login', async (req: Request, res: Response) => {
    try {
        const { email, password } = req.body;

        if (!email || !password) {
            return res.status(400).json({
                success: false,
                error: {
                    code: 'VALIDATION_ERROR',
                    message: 'Email and password are required.',
                },
            });
        }

        const result = await authService.login({
            email,
            password,
        });

        return res.status(200).json({
            success: true,
            data: result,
            message: 'Login successful.',
        });
    } catch (error) {
        if (error instanceof Error && error.message === 'INVALID_CREDENTIALS') {
            return res.status(401).json({
                success: false,
                error: {
                    code: 'INVALID_CREDENTIALS',
                    message: 'Invalid email or password.',
                },
            });
        }

        console.error('Login error:', error);

        return res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Unable to process login.',
            },
        });
    }
});

router.get('/me', authenticateJwt, (req: AuthenticatedRequest, res: Response) => {
    return res.status(200).json({
        success: true,
        data: {
            user: req.user,
        },
        message: 'Authenticated user retrieved successfully.',
    });
});

router.post('/register', async (req: Request, res: Response) => {
    try {
        const { name, email, password } = req.body;

        const result = await authService.register({
            name,
            email,
            password,
        });

        return res.status(201).json({
            success: true,
            data: result,
            message: 'Registration successful.',
        });
    } catch (error) {
        if (error instanceof Error) {
            if (error.message === 'VALIDATION_ERROR') {
                return res.status(400).json({
                    success: false,
                    error: {
                        code: 'VALIDATION_ERROR',
                        message: 'Name, email and password are required.',
                    },
                });
            }

            if (error.message === 'PASSWORD_TOO_SHORT') {
                return res.status(400).json({
                    success: false,
                    error: {
                        code: 'PASSWORD_TOO_SHORT',
                        message: 'Password must be at least 8 characters long.',
                    },
                });
            }

            if (error.message === 'EMAIL_ALREADY_EXISTS') {
                return res.status(409).json({
                    success: false,
                    error: {
                        code: 'EMAIL_ALREADY_EXISTS',
                        message: 'An account with this email already exists.',
                    },
                });
            }
        }

        console.error('Registration error:', error);

        return res.status(500).json({
            success: false,
            error: {
                code: 'INTERNAL_SERVER_ERROR',
                message: 'Unable to process registration.',
            },
        });
    }
});

export default router;