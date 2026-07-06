export function extractBearerToken(request: Request) {
  const authorization = request.headers.get('authorization')

  if (!authorization) {
    return null
  }

  const [scheme, token] = authorization.split(' ')

  if (scheme !== 'Bearer' || !token) {
    return null
  }

  return token.trim() || null
}
