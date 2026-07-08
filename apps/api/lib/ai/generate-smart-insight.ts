import type { AiInsightDraft } from '@/types/ai'
import { buildInsightPrompt } from '@/lib/ai/prompts'
import { generateOpenAiJson } from '@/lib/ai/openai'

export async function generateSmartInsight(summary: {
  totalBalance: number
  monthlyProfitPercent: number
  activeAssetsLabel: string
  expenseThisMonth: number
  expenseLastMonth: number
  topCategory: string
  topCategoryPercent: number
}) {
  return generateOpenAiJson<AiInsightDraft>(buildInsightPrompt(summary))
}
