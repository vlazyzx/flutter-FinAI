import { Types } from 'mongoose'
import { connectToDatabase } from '@/lib/mongodb/connection'
import { verifyPassword } from '@/lib/auth/password'
import { signAccessToken, signRefreshToken } from '@/lib/auth/jwt'
import { createSession } from '@/lib/auth/session'
import { buildAuthResponse } from '@/lib/auth/build-auth-response'
import { loginSchema } from '@/lib/validators/auth'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { UserModel } from '@/models/user'

const ACCESS_TOKEN_EXPIRES_IN = 900
const REFRESH_TOKEN_EXPIRES_IN = 2592000

export async function POST(request: Request) {
  try {
    await connectToDatabase()

    const json = await request.json()
    const parsed = loginSchema.safeParse(json)

    if (!parsed.success) {
      return errorResponse({
        message: 'Validation failed',
        code: 'VALIDATION_ERROR',
        status: 422,
        fields: parsed.error.flatten().fieldErrors,
      })
    }

    const { email, password } = parsed.data

    const user = await UserModel.findOne({
      email,
      deletedAt: null,
    })

    if (!user) {
      return errorResponse({
        message: 'Invalid email or password',
        code: 'INVALID_CREDENTIALS',
        status: 401,
      })
    }

    const passwordMatches = await verifyPassword(password, user.passwordHash)

    if (!passwordMatches) {
      return errorResponse({
        message: 'Invalid email or password',
        code: 'INVALID_CREDENTIALS',
        status: 401,
      })
    }

    user.lastLoginAt = new Date()
    await user.save()

    const sessionId = new Types.ObjectId().toString()

    const accessToken = signAccessToken({
      sub: user._id.toString(),
      email: user.email,
      type: 'access',
    })

    const refreshToken = signRefreshToken({
      sub: user._id.toString(),
      sessionId,
      type: 'refresh',
    })

    await createSession({
      sessionId,
      userId: user._id.toString(),
      refreshToken,
      expiresAt: new Date(Date.now() + REFRESH_TOKEN_EXPIRES_IN * 1000),
      deviceInfo: {
        userAgent: request.headers.get('user-agent'),
      },
      ipAddress: request.headers.get('x-forwarded-for') ?? null,
    })

    return successResponse(
      buildAuthResponse({
        user,
        accessToken,
        refreshToken,
        accessTokenExpiresIn: ACCESS_TOKEN_EXPIRES_IN,
        refreshTokenExpiresIn: REFRESH_TOKEN_EXPIRES_IN,
      }),
      {
        message: 'Login successful',
        status: 200,
      },
    )
  } catch {
    return errorResponse({
      message: 'Internal server error',
      code: 'INTERNAL_SERVER_ERROR',
      status: 500,
    })
  }
}
