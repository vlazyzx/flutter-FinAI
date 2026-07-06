import crypto from 'crypto'
import { Types } from 'mongoose'
import { SessionModel } from '@/models/session'

type CreateSessionInput = {
  sessionId?: string
  userId: string
  refreshToken: string
  expiresAt: Date
  deviceInfo?: {
    platform?: string | null
    appVersion?: string | null
    deviceName?: string | null
    userAgent?: string | null
  }
  ipAddress?: string | null
}

function hashToken(token: string) {
  return crypto.createHash('sha256').update(token).digest('hex')
}

export async function createSession(input: CreateSessionInput) {
  const sessionId = input.sessionId ?? new Types.ObjectId().toString()
  const tokenHash = hashToken(input.refreshToken)

  const session = await SessionModel.create({
    _id: sessionId,
    userId: input.userId,
    tokenHash,
    deviceInfo: {
      platform: input.deviceInfo?.platform ?? null,
      appVersion: input.deviceInfo?.appVersion ?? null,
      deviceName: input.deviceInfo?.deviceName ?? null,
      userAgent: input.deviceInfo?.userAgent ?? null,
    },
    ipAddress: input.ipAddress ?? null,
    expiresAt: input.expiresAt,
    revokedAt: null,
  })

  return session
}

export async function findActiveSessionByRefreshToken(refreshToken: string) {
  const tokenHash = hashToken(refreshToken)

  return SessionModel.findOne({
    tokenHash,
    revokedAt: null,
    expiresAt: { $gt: new Date() },
  })
}

export async function revokeSessionById(sessionId: string) {
  return SessionModel.findOneAndUpdate(
    {
      _id: sessionId,
      revokedAt: null,
    },
    {
      revokedAt: new Date(),
    },
    {
      new: true,
    },
  )
}

export async function findSessionById(sessionId: string) {
  return SessionModel.findById(sessionId)
}
