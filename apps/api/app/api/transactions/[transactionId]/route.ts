import { connectToDatabase } from '@/lib/mongodb/connection'
import { getAuthUser } from '@/lib/auth/get-auth-user'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { TransactionModel } from '@/models/transaction'

type RouteContext = {
  params: Promise<{
    transactionId: string
  }>
}

export async function GET(request: Request, context: RouteContext) {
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

    const { transactionId } = await context.params

    const transaction = await TransactionModel.findOne({
      _id: transactionId,
      userId: auth.user._id,
      deletedAt: null,
      status: { $ne: 'deleted' },
    }).lean()

    if (!transaction) {
      return errorResponse({
        message: 'Transaction not found',
        code: 'TRANSACTION_NOT_FOUND',
        status: 404,
      })
    }

    return successResponse(
      {
        id: transaction._id.toString(),
        title: transaction.merchant || transaction.note || 'Untitled Transaction',
        subtitle: transaction.type === 'income' ? 'Income' : 'Expense',
        amount: transaction.amount,
        currency: transaction.currency,
        type: transaction.type,
        icon: transaction.type === 'income' ? 'payments' : 'receipt_long',
        note: transaction.note,
        transactionDate: transaction.transactionDate,
      },
      {
        message: 'Transaction fetched successfully',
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
