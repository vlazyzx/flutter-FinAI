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
    const limitParam = searchParams.get('limit')
    const limit = limitParam != null ? Number(limitParam) : 20

    const items = await TransactionModel.find({
      userId: auth.user._id,
      deletedAt: null,
      status: { $ne: 'deleted' },
    })
      .sort({ transactionDate: -1, createdAt: -1 })
      .limit(Number.isFinite(limit) && limit > 0 ? limit : 20)
      .lean()

    const mappedItems = items.map((item) => ({
      id: item._id.toString(),
      title: item.merchant || item.note || 'Untitled Transaction',
      subtitle: [item.type === 'income' ? 'Income' : 'Expense', formatDate(item.transactionDate)]
        .filter(Boolean)
        .join(' • '),
      amount: item.amount,
      currency: item.currency,
      type: item.type,
      icon: item.type === 'income' ? 'payments' : 'receipt_long',
    }))

    return successResponse(
      {
        items: mappedItems,
        pagination: {
          limit: Number.isFinite(limit) && limit > 0 ? limit : 20,
          count: mappedItems.length,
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

function formatDate(value: Date) {
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: '2-digit',
    year: 'numeric',
  }).format(new Date(value))
}
