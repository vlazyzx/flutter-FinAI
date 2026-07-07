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

    const confirmedTransactions = await TransactionModel.find({
      userId: auth.user._id,
      deletedAt: null,
      status: 'confirmed',
    }).lean()

    const totalBalance = confirmedTransactions.reduce((total, transaction) => {
      return transaction.type === 'income'
        ? total + transaction.amount
        : total - transaction.amount
    }, 0)

    const now = new Date()
    const currentMonthStart = new Date(now.getFullYear(), now.getMonth(), 1)
    const previousMonthStart = new Date(now.getFullYear(), now.getMonth() - 1, 1)
    const previousMonthEnd = new Date(
      now.getFullYear(),
      now.getMonth(),
      0,
      23,
      59,
      59,
      999,
    )

    const currentMonthNet = confirmedTransactions
      .filter(
        (transaction) => new Date(transaction.transactionDate) >= currentMonthStart,
      )
      .reduce((total, transaction) => {
        return transaction.type === 'income'
          ? total + transaction.amount
          : total - transaction.amount
      }, 0)

    const previousMonthNet = confirmedTransactions
      .filter((transaction) => {
        const transactionDate = new Date(transaction.transactionDate)
        return (
          transactionDate >= previousMonthStart &&
          transactionDate <= previousMonthEnd
        )
      })
      .reduce((total, transaction) => {
        return transaction.type === 'income'
          ? total + transaction.amount
          : total - transaction.amount
      }, 0)

    const monthlyProfitPercent =
      previousMonthNet === 0
        ? currentMonthNet === 0
          ? 0
          : 100
        : ((currentMonthNet - previousMonthNet) / previousMonthNet) * 100

    const activeAssetsCount = new Set(
      confirmedTransactions
        .map((transaction) => transaction.accountId?.toString())
        .filter((value): value is string => Boolean(value)),
    ).size

    const expenseThisMonth = confirmedTransactions
      .filter((transaction) => {
        return (
          transaction.type === 'expense' &&
          new Date(transaction.transactionDate) >= currentMonthStart
        )
      })
      .reduce((sum, item) => sum + item.amount, 0)

    const expenseLastMonth = confirmedTransactions
      .filter((transaction) => {
        const transactionDate = new Date(transaction.transactionDate)
        return (
          transaction.type === 'expense' &&
          transactionDate >= previousMonthStart &&
          transactionDate <= previousMonthEnd
        )
      })
      .reduce((sum, item) => sum + item.amount, 0)

    const spendingDiff =
      expenseLastMonth === 0
        ? 0
        : ((expenseThisMonth - expenseLastMonth) / expenseLastMonth) * 100

    const insightTitle =
      expenseThisMonth <= expenseLastMonth
        ? 'Spending is under control'
        : 'Spending increased this month'

    const insightDescription =
      expenseLastMonth === 0
        ? 'Your spending history is still building. Keep tracking transactions for sharper insights.'
        : expenseThisMonth <= expenseLastMonth
          ? `Your expenses are ${Math.abs(spendingDiff).toFixed(1)}% lower than last month.`
          : `Your expenses are ${spendingDiff.toFixed(1)}% higher than last month. Review recent spending trends.`

    return successResponse(
      {
        totalBalance,
        currency: auth.user.currency,
        monthlyProfitPercent: Number(monthlyProfitPercent.toFixed(1)),
        activeAssetsCount,
        activeAssetsLabel: `${activeAssetsCount} Positions`,
        insightTitle,
        insightDescription,
      },
      {
        message: 'Analytics summary fetched successfully',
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
