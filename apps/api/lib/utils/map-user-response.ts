import type { HydratedDocument } from 'mongoose'
import type { UserDocument } from '@/models/user'

export type AuthUserResponse = {
  id: string
  fullName: string
  email: string
  avatarUrl: string | null
  currency: string
  timezone: string
  theme: 'light' | 'dark' | 'system'
  notificationsEnabled: boolean
  onboardingCompleted: boolean
  lastLoginAt: Date | null
  createdAt: Date
  updatedAt: Date
}

export function mapUserResponse(
  user: HydratedDocument<UserDocument>,
): AuthUserResponse {
  return {
    id: user._id.toString(),
    fullName: user.fullName,
    email: user.email,
    avatarUrl: user.avatarUrl ?? null,
    currency: user.currency,
    timezone: user.timezone,
    theme: user.theme,
    notificationsEnabled: user.notificationsEnabled,
    onboardingCompleted: user.onboardingCompleted,
    lastLoginAt: user.lastLoginAt ?? null,
    createdAt: user.createdAt,
    updatedAt: user.updatedAt,
  }
}
