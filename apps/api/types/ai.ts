export type AiChatRequest = {
  message: string
  chatId?: string
}

export type AiTransactionDraft = {
  type: 'income' | 'expense'
  amount: number
  currency: string
  merchant: string | null
  category: string | null
  transactionDate: string | null
  note: string | null
}

export type AiInsightDraft = {
  title: string
  description: string
  severity: 'info' | 'warning' | 'positive'
}

export type AiChatResponse = {
  chatId: string
  assistantMessage: string
  transactionDraft: AiTransactionDraft | null
  insight: AiInsightDraft | null
}
