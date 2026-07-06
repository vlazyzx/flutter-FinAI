import { connectToDatabase } from '@/lib/mongodb/connection'
import { getAuthUser } from '@/lib/auth/get-auth-user'
import { successResponse, errorResponse } from '@/lib/utils/api-response'
import { mapUserResponse } from '@/lib/utils/map-user-response'

export async function GET(request: Request) {
  try {
    await connectToDatabase()

    const auth = await getAuthUser(request)

    if (!auth.ok) {
      return errorResponse({
        message: auth.error.message,
        code: auth.error.code,
        status: auth.status,
      })
    }

    return successResponse(
      {
        user: mapUserResponse(auth.user),
      },
      {
        message: 'Authenticated user fetched successfully',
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
