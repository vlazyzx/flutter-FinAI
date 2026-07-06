import { NextResponse } from 'next/server'

export type ApiErrorCode =
  | 'VALIDATION_ERROR'
  | 'EMAIL_ALREADY_EXISTS'
  | 'INVALID_CREDENTIALS'
  | 'UNAUTHORIZED'
  | 'INVALID_ACCESS_TOKEN'
  | 'INVALID_REFRESH_TOKEN'
  | 'SESSION_REVOKED'
  | 'SESSION_MISMATCH'
  | 'SESSION_NOT_FOUND'
  | 'USER_NOT_FOUND'
  | 'INTERNAL_SERVER_ERROR'

export type ApiFieldErrors = Record<string, string[] | undefined>

export function successResponse<T>(
  data: T,
  options?: {
    message?: string
    status?: number
  },
) {
  return NextResponse.json(
    {
      success: true,
      message: options?.message ?? 'Success',
      data,
    },
    {
      status: options?.status ?? 200,
    },
  )
}

export function errorResponse(options: {
  message: string
  code: ApiErrorCode | string
  status?: number
  fields?: ApiFieldErrors
}) {
  return NextResponse.json(
    {
      success: false,
      message: options.message,
      error: {
        code: options.code,
        ...(options.fields ? { fields: options.fields } : {}),
      },
    },
    {
      status: options.status ?? 400,
    },
  )
}
