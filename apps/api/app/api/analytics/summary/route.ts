import { connectToDatabase } from '@/lib/mongodb/connection'
import { getAuthUser } from '@/lib/auth/get-auth-user'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { TransactionModel } from '@/models/transaction'
import { generateSmartInsight } from '@/lib/ai/generate-smart-insight'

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
    const previousMonthEnd = new Date(now.getFullYear(), now.getMonth(), 0, 23, 59, 59, 999)

    const currentMonthNet = confirmedTransactions
      .filter((transaction) => new Date(transaction.transactionDate) >= currentMonthStart)
      .reduce((total, transaction) => {
        return transaction.type === 'income'
          ? total + transaction.amount
          : total - transaction.amount
      }, 0)

    const previousMonthNet = confirmedTransactions
      .filter((transaction) => {
        const transactionDate = new Date(transaction.transactionDate)
        return transactionDate >= previousMonthStart && transactionDate <= previousMonthEnd
      })
      .reduce((total, transaction) => {
        return transaction.type === 'income'
          ? total + transaction.amount
          : total - transaction.amount
      }, 0)

    const monthlyProfitPercent =
      previousMonthNet === 0
        ? currentMonthNet === 0 ? 0 : 100
        : ((currentMonthNet - previousMonthNet) / previousMonthNet) * 100

    const activeAssetsCount = new Set(
      confirmedTransactions
        .map((transaction) => transaction.accountId?.toString())
        .filter((value): value is string => Boolean(value)),
    ).size

    const expenseThisMonthTransactions = confirmedTransactions.filter((transaction) => {
      return transaction.type === 'expense' && new Date(transaction.transactionDate) >= currentMonthStart
    })

    const expenseLastMonthTransactions = confirmedTransactions.filter((transaction) => {
      const transactionDate = new Date(transaction.transactionDate)
      return transaction.type === 'expense' &&
        transactionDate >= previousMonthStart &&
        transactionDate <= previousMonthEnd
    })

    const expenseThisMonth = expenseThisMonthTransactions.reduce((sum, item) => sum + item.amount, 0)
    const expenseLastMonth = expenseLastMonthTransactions.reduce((sum, item) => sum + item.amount, 0)

    const groupedExpenses = new Map<string, number>()
    for (const transaction of expenseThisMonthTransactions) {
      const key = transaction.merchant || transaction.note || 'General Spending'
      groupedExpenses.set(key, (groupedExpenses.get(key) || 0) + transaction.amount)
    }

    const sortedCategories = [...groupedExpenses.entries()].sort((a, b) => b[1] - a[1])
    const topCategory = sortedCategories[0]?.[0] ?? 'General Spending'
    const topCategoryAmount = sortedCategories[0]?.[1] ?? 0
    const topCategoryPercent = expenseThisMonth === 0 ? 0 : (topCategoryAmount / expenseThisMonth) * 100

    const generatedInsight = await generateSmartInsight({
      totalBalance,
      monthlyProfitPercent: Number(monthlyProfitPercent.toFixed(1)),
      activeAssetsLabel: `${activeAssetsCount} Positions`,
      expenseThisMonth,
      expenseLastMonth,
      topCategory,
      topCategoryPercent: Number(topCategoryPercent.toFixed(1)),
    })

    return successResponse(
      {
        totalBalance,
        currency: auth.user.currency,
        monthlyProfitPercent: Number(monthlyProfitPercent.toFixed(1)),
        activeAssetsCount,
        activeAssetsLabel: `${activeAssetsCount} Positions`,
        insightTitle: generatedInsight.title,
        insightDescription: generatedInsight.description,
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
