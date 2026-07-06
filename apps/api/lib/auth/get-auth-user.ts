import { UserModel } from '@/models/user'
import { verifyAccessToken } from '@/lib/auth/jwt'
import { extractBearerToken } from '@/lib/auth/extract-bearer-token'

export async function getAuthUser(request: Request) {
  const token = extractBearerToken(request)

  if (!token) {
    return {
      ok: false as const,
      status: 401,
      error: {
        code: 'UNAUTHORIZED',
        message: 'Unauthorized',
      },
    }
  }

  let payload: ReturnType<typeof verifyAccessToken>

  try {
    payload = verifyAccessToken(token)
  } catch {
    return {
      ok: false as const,
      status: 401,
      error: {
        code: 'INVALID_ACCESS_TOKEN',
        message: 'Access token is invalid or expired',
      },
    }
  }

  const user = await UserModel.findOne({
    _id: payload.sub,
    deletedAt: null,
  })

  if (!user) {
    return {
      ok: false as const,
      status: 404,
      error: {
        code: 'USER_NOT_FOUND',
        message: 'User not found',
      },
    }
  }

  return {
    ok: true as const,
    user,
    token,
    payload,
  }
}
