export type AuthUserDto = {
  id: string
  fullName: string
  email: string
  avatarUrl: string | null
  currency: string
  timezone: string
  theme: 'light' | 'dark' | 'system'
  notificationsEnabled: boolean
  onboardingCompleted: boolean
  lastLoginAt?: Date | null
  createdAt: Date
  updatedAt: Date
}

export type LoginRequest = {
  email: string
  password: string
}

export type SignupRequest = {
  fullName: string
  email: string
  password: string
}

export type AuthTokensResponse = {
  accessToken: string
  refreshToken: string
  accessTokenExpiresIn: number
  refreshTokenExpiresIn: number
}
