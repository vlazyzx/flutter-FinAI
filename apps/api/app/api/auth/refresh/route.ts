import { Types } from 'mongoose'
import { connectToDatabase } from '@/lib/mongodb/connection'
import { verifyRefreshToken, signAccessToken, signRefreshToken } from '@/lib/auth/jwt'
import {
  findActiveSessionByRefreshToken,
  revokeSessionById,
  createSession,
} from '@/lib/auth/session'
import { refreshSchema } from '@/lib/validators/auth'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { UserModel } from '@/models/user'

const ACCESS_TOKEN_EXPIRES_IN = 900
const REFRESH_TOKEN_EXPIRES_IN = 2592000

export async function POST(request: Request) {
  try {
    await connectToDatabase()

    const json = await request.json()
    const parsed = refreshSchema.safeParse(json)

    if (!parsed.success) {
      return errorResponse({
        message: 'Validation failed',
        code: 'VALIDATION_ERROR',
        status: 422,
        fields: parsed.error.flatten().fieldErrors,
      })
    }

    const { refreshToken } = parsed.data

    let refreshPayload: ReturnType<typeof verifyRefreshToken>

    try {
      refreshPayload = verifyRefreshToken(refreshToken)
    } catch {
      return errorResponse({
        message: 'Refresh token is invalid or expired',
        code: 'INVALID_REFRESH_TOKEN',
        status: 401,
      })
    }

    const currentSession = await findActiveSessionByRefreshToken(refreshToken)

    if (!currentSession) {
      return errorResponse({
        message: 'Session not found or inactive',
        code: 'SESSION_REVOKED',
        status: 401,
      })
    }

    if (currentSession._id.toString() !== refreshPayload.sessionId) {
      return errorResponse({
        message: 'Session mismatch',
        code: 'SESSION_MISMATCH',
        status: 401,
      })
    }

    const user = await UserModel.findOne({
      _id: refreshPayload.sub,
      deletedAt: null,
    })

    if (!user) {
      return errorResponse({
        message: 'User not found',
        code: 'USER_NOT_FOUND',
        status: 404,
      })
    }

    await revokeSessionById(currentSession._id.toString())

    const newSessionId = new Types.ObjectId().toString()

    const accessToken = signAccessToken({
      sub: user._id.toString(),
      email: user.email,
      type: 'access',
    })

    const newRefreshToken = signRefreshToken({
      sub: user._id.toString(),
      sessionId: newSessionId,
      type: 'refresh',
    })

    await createSession({
      sessionId: newSessionId,
      userId: user._id.toString(),
      refreshToken: newRefreshToken,
      expiresAt: new Date(Date.now() + REFRESH_TOKEN_EXPIRES_IN * 1000),
      deviceInfo: {
        userAgent: request.headers.get('user-agent'),
      },
      ipAddress: request.headers.get('x-forwarded-for') ?? null,
    })

    return successResponse(
      {
        tokens: {
          accessToken,
          refreshToken: newRefreshToken,
          accessTokenExpiresIn: ACCESS_TOKEN_EXPIRES_IN,
          refreshTokenExpiresIn: REFRESH_TOKEN_EXPIRES_IN,
        },
      },
      {
        message: 'Token refreshed successfully',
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
