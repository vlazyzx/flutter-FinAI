import type { AiChatResponse } from '@/types/ai'
import { generateOpenAiJson } from '@/lib/ai/openai'
import { buildTransactionExtractionPrompt } from '@/lib/ai/prompts'

export async function extractTransactionFromMessage(message: string) {
  const nowIso = new Date().toISOString()
  return generateOpenAiJson<AiChatResponse>(
    buildTransactionExtractionPrompt(message, nowIso),
  )
}
