const mongodbUri = process.env.MONGODB_URI
const jwtAccessSecret = process.env.JWT_ACCESS_SECRET
const jwtRefreshSecret = process.env.JWT_REFRESH_SECRET
const openAiApiKey = process.env.OPENAI_API_KEY

if (!mongodbUri) {
  throw new Error('MONGODB_URI is not set')
}

if (!jwtAccessSecret) {
  throw new Error('JWT_ACCESS_SECRET is not set')
}

if (!jwtRefreshSecret) {
  throw new Error('JWT_REFRESH_SECRET is not set')
}

if (!openAiApiKey) {
  throw new Error('OPENAI_API_KEY is not set')
}

export const env = {
  mongodbUri,
  jwtAccessSecret,
  jwtRefreshSecret,
  openAiApiKey,
  openAiModel: process.env.OPENAI_MODEL || 'gpt-4o-mini',
  accessTokenTtl: process.env.ACCESS_TOKEN_TTL || '15m',
  refreshTokenTtl: process.env.REFRESH_TOKEN_TTL || '30d',
  bcryptSaltRounds: Number(process.env.BCRYPT_SALT_ROUNDS || 12),
}
