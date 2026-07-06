import type { HydratedDocument } from 'mongoose'
import type { UserDocument } from '@/models/user'
import { mapUserResponse } from '@/lib/utils/map-user-response'

export type AuthTokensResponse = {
  accessToken: string
  refreshToken: string
  accessTokenExpiresIn: number
  refreshTokenExpiresIn: number
}

type BuildAuthResponseInput = {
  user: HydratedDocument<UserDocument>
  accessToken: string
  refreshToken: string
  accessTokenExpiresIn: number
  refreshTokenExpiresIn: number
}

export function buildAuthResponse(input: BuildAuthResponseInput) {
  return {
    user: mapUserResponse(input.user),
    tokens: {
      accessToken: input.accessToken,
      refreshToken: input.refreshToken,
      accessTokenExpiresIn: input.accessTokenExpiresIn,
      refreshTokenExpiresIn: input.refreshTokenExpiresIn,
    },
  }
}
