import { Types } from 'mongoose'
import { connectToDatabase } from '@/lib/mongodb/connection'
import { getAuthUser } from '@/lib/auth/get-auth-user'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { TransactionModel } from '@/models/transaction'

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

    const { searchParams } = new URL(request.url)
    const pageParam = searchParams.get('page')
    const limitParam = searchParams.get('limit')
    const typeParam = searchParams.get('type')
    const searchParam = searchParams.get('search')?.trim()

    const page = pageParam != null ? Number(pageParam) : 1
    const limit = limitParam != null ? Number(limitParam) : 20
    const safePage = Number.isFinite(page) && page > 0 ? page : 1
    const safeLimit = Number.isFinite(limit) && limit > 0 ? limit : 20

    const query: Record<string, unknown> = {
      userId: auth.user._id,
      deletedAt: null,
      status: { $ne: 'deleted' },
    }

    if (typeParam === 'income' || typeParam === 'expense') {
      query.type = typeParam
    }

    if (searchParam != null && searchParam.length > 0) {
      query.$or = [
        { merchant: { $regex: searchParam, $options: 'i' } },
        { note: { $regex: searchParam, $options: 'i' } },
      ]
    }

    const items = await TransactionModel.find(query)
      .sort({ transactionDate: -1, createdAt: -1 })
      .skip((safePage - 1) * safeLimit)
      .limit(safeLimit)
      .lean()

    const total = await TransactionModel.countDocuments(query)

    const mappedItems = items.map((item) => ({
      id: item._id.toString(),
      title: item.merchant || item.note || 'Untitled Transaction',
      subtitle: [
        item.type === 'income' ? 'Income' : 'Expense',
        formatDate(item.transactionDate),
      ]
        .filter(Boolean)
        .join(' • '),
      amount: item.amount,
      currency: item.currency,
      type: item.type,
      icon: item.type === 'income' ? 'payments' : 'receipt_long',
      note: item.note,
      transactionDate: item.transactionDate,
    }))

    return successResponse(
      {
        items: mappedItems,
        pagination: {
          page: safePage,
          limit: safeLimit,
          count: mappedItems.length,
          total,
          hasNext: safePage * safeLimit < total,
        },
      },
      {
        message: 'Transactions fetched successfully',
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

export async function POST(request: Request) {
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

    const json = (await request.json()) as {
      type?: 'income' | 'expense'
      amount?: number
      currency?: string
      merchant?: string | null
      category?: string | null
      transactionDate?: string
      note?: string | null
      createdBy?: 'manual' | 'receipt_ocr' | 'import' | 'ai'
    }

    if (!json.type || !json.amount || !json.currency || !json.transactionDate) {
      return errorResponse({
        message: 'Validation failed',
        code: 'VALIDATION_ERROR',
        status: 422,
      })
    }

    const transaction = await TransactionModel.create({
      _id: new Types.ObjectId(),
      userId: auth.user._id,
      type: json.type,
      amount: json.amount,
      currency: json.currency,
      merchant: json.merchant ?? null,
      note: json.note ?? null,
      transactionDate: new Date(json.transactionDate),
      createdBy: json.createdBy ?? 'manual',
      status: 'confirmed',
    })

    return successResponse(
      {
        transaction: {
          id: transaction._id.toString(),
          type: transaction.type,
          amount: transaction.amount,
          currency: transaction.currency,
          merchant: transaction.merchant,
          category: json.category ?? null,
          transactionDate: transaction.transactionDate,
          note: transaction.note,
          createdBy: transaction.createdBy,
          createdAt: transaction.createdAt,
        },
      },
      {
        message: 'Transaction created successfully',
        status: 201,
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

function formatDate(value: Date) {
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: '2-digit',
    year: 'numeric',
  }).format(new Date(value))
}
