import { generateOpenAiJson } from '@/lib/ai/openai'

export async function generateGeminiJson<T>(prompt: string): Promise<T> {
  return generateOpenAiJson<T>(prompt)
}
