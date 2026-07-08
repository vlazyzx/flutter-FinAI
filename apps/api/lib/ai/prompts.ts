export function buildTransactionExtractionPrompt(message: string, nowIsoString: string) {
  return `You are FinAI transaction extraction engine. Extract a transaction draft from the user's message. If the message does not describe a financial transaction, return JSON with transactionDraft as null.

Current datetime: ${nowIsoString}

Return ONLY valid JSON in this exact shape:
{
  "assistantMessage": "string",
  "transactionDraft": {
    "type": "income or expense",
    "amount": number,
    "currency": "IDR",
    "merchant": "string or null",
    "category": "string or null",
    "transactionDate": "ISO string or null",
    "note": "string or null"
  }
}

Rules:
- If user talks about spending, type = expense.
- If user talks about receiving money, salary, income, transfer in, type = income.
- If amount is in rupiah wording like 45 ribu, convert to 45000.
- If date is vague like today, tadi siang, yesterday, infer closest ISO datetime.
- Merchant should be concise and capitalized.
- Category should be a human-readable category like Food & Dining, Transport, Shopping.
- assistantMessage should be a short natural Indonesian response.
- If not enough confidence this is a transaction, set transactionDraft to null.

User message: ${message}`
}

export function buildInsightPrompt(summary: {
  totalBalance: number
  monthlyProfitPercent: number
  activeAssetsLabel: string
  expenseThisMonth: number
  expenseLastMonth: number
  topCategory: string
  topCategoryPercent: number
}) {
  return `You are FinAI financial advisor. Write one short smart insight in Indonesian for a personal finance dashboard.

Input:
- totalBalance: ${summary.totalBalance}
- monthlyProfitPercent: ${summary.monthlyProfitPercent}
- activeAssetsLabel: ${summary.activeAssetsLabel}
- expenseThisMonth: ${summary.expenseThisMonth}
- expenseLastMonth: ${summary.expenseLastMonth}
- topCategory: ${summary.topCategory}
- topCategoryPercent: ${summary.topCategoryPercent}

Return ONLY valid JSON in this shape:
{
  "title": "string",
  "description": "string",
  "severity": "info | warning | positive"
}

Rules:
- Keep it short, premium, useful.
- Mention unnecessary spending if trend looks risky.
- Mention a realistic percentage reduction recommendation if helpful.
- Use Indonesian.
- No markdown.`
}
