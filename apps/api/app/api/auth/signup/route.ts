import { Types } from 'mongoose'
import { connectToDatabase } from '@/lib/mongodb/connection'
import { hashPassword } from '@/lib/auth/password'
import { signAccessToken, signRefreshToken } from '@/lib/auth/jwt'
import { createSession } from '@/lib/auth/session'
import { buildAuthResponse } from '@/lib/auth/build-auth-response'
import { signupSchema } from '@/lib/validators/auth'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { UserModel } from '@/models/user'

const ACCESS_TOKEN_EXPIRES_IN = 900
const REFRESH_TOKEN_EXPIRES_IN = 2592000

export async function POST(request: Request) {
  try {
    await connectToDatabase()

    const json = await request.json()
    const parsed = signupSchema.safeParse(json)

    if (!parsed.success) {
      return errorResponse({
        message: 'Validation failed',
        code: 'VALIDATION_ERROR',
        status: 422,
        fields: parsed.error.flatten().fieldErrors,
      })
    }

    const { fullName, email, password } = parsed.data

    const existingUser = await UserModel.findOne({ email })

    if (existingUser) {
      return errorResponse({
        message: 'Email already registered',
        code: 'EMAIL_ALREADY_EXISTS',
        status: 409,
      })
    }

    const passwordHash = await hashPassword(password)

    const user = await UserModel.create({
      fullName,
      email,
      passwordHash,
      currency: 'IDR',
      timezone: 'Asia/Jakarta',
      theme: 'system',
      notificationsEnabled: true,
      onboardingCompleted: false,
    })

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
        message: 'Account created successfully',
        status: 201,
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
