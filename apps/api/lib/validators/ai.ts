import { z } from 'zod'

export const aiChatSchema = z.object({
  message: z.string().min(1, 'Message is required').max(2000),
  chatId: z.string().optional(),
})
