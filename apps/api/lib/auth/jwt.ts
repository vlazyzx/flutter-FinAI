import jwt, { type JwtPayload, type SignOptions } from 'jsonwebtoken'
import { env } from '@/config/env'

export type AccessTokenPayload = {
  sub: string
  email: string
  type: 'access'
}

export type RefreshTokenPayload = {
  sub: string
  sessionId: string
  type: 'refresh'
}

const accessTokenTtl = env.accessTokenTtl as SignOptions['expiresIn']
const refreshTokenTtl = env.refreshTokenTtl as SignOptions['expiresIn']

export function signAccessToken(payload: AccessTokenPayload) {
  return jwt.sign(payload, env.jwtAccessSecret, {
    expiresIn: accessTokenTtl,
  })
}

export function signRefreshToken(payload: RefreshTokenPayload) {
  return jwt.sign(payload, env.jwtRefreshSecret, {
    expiresIn: refreshTokenTtl,
  })
}

export function verifyAccessToken(token: string) {
  return jwt.verify(token, env.jwtAccessSecret) as JwtPayload & AccessTokenPayload
}

export function verifyRefreshToken(token: string) {
  return jwt.verify(token, env.jwtRefreshSecret) as JwtPayload & RefreshTokenPayload
}
