import { connectToDatabase } from '@/lib/mongodb/connection'
import { extractBearerToken } from '@/lib/auth/extract-bearer-token'
import { verifyAccessToken, verifyRefreshToken } from '@/lib/auth/jwt'
import { revokeSessionById } from '@/lib/auth/session'
import { logoutSchema } from '@/lib/validators/auth'
import { errorResponse, successResponse } from '@/lib/utils/api-response'

export async function POST(request: Request) {
  try {
    await connectToDatabase()

    const accessToken = extractBearerToken(request)

    if (!accessToken) {
      return errorResponse({
        message: 'Unauthorized',
        code: 'UNAUTHORIZED',
        status: 401,
      })
    }

    let accessPayload: ReturnType<typeof verifyAccessToken>

    try {
      accessPayload = verifyAccessToken(accessToken)
    } catch {
      return errorResponse({
        message: 'Access token is invalid or expired',
        code: 'INVALID_ACCESS_TOKEN',
        status: 401,
      })
    }

    const json = await request.json()
    const parsed = logoutSchema.safeParse(json)

    if (!parsed.success) {
      return errorResponse({
        message: 'Validation failed',
        code: 'VALIDATION_ERROR',
        status: 422,
        fields: parsed.error.flatten().fieldErrors,
      })
    }

    let refreshPayload: ReturnType<typeof verifyRefreshToken>

    try {
      refreshPayload = verifyRefreshToken(parsed.data.refreshToken)
    } catch {
      return errorResponse({
        message: 'Refresh token is invalid or expired',
        code: 'INVALID_REFRESH_TOKEN',
        status: 401,
      })
    }

    if (refreshPayload.sub !== accessPayload.sub) {
      return errorResponse({
        message: 'Session mismatch',
        code: 'SESSION_MISMATCH',
        status: 401,
      })
    }

    await revokeSessionById(refreshPayload.sessionId)

    return successResponse(
      { revoked: true },
      {
        message: 'Logout successful',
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
