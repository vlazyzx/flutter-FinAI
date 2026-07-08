import { Types } from 'mongoose'
import { connectToDatabase } from '@/lib/mongodb/connection'
import { getAuthUser } from '@/lib/auth/get-auth-user'
import { errorResponse, successResponse } from '@/lib/utils/api-response'
import { AiChatModel } from '@/models/ai_chat'
import { AiMessageModel } from '@/models/ai_message'
import { aiChatSchema } from '@/lib/validators/ai'
import { extractTransactionFromMessage } from '@/lib/ai/extract-transaction'

export async function POST(request: Request) {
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

    const json = await request.json()
    const parsed = aiChatSchema.safeParse(json)

    if (!parsed.success) {
      return errorResponse({
        message: 'Validation failed',
        code: 'VALIDATION_ERROR',
        status: 422,
        fields: parsed.error.flatten().fieldErrors,
      })
    }

    const { message, chatId } = parsed.data

    const chat = chatId
      ? await AiChatModel.findOne({ _id: chatId, userId: auth.user._id })
      : await AiChatModel.create({
          _id: new Types.ObjectId(),
          userId: auth.user._id,
          title: message.slice(0, 60),
          lastMessageAt: new Date(),
        })

    if (!chat) {
      return errorResponse({
        message: 'Chat not found',
        code: 'CHAT_NOT_FOUND',
        status: 404,
      })
    }

    await AiMessageModel.create({
      chatId: chat._id,
      userId: auth.user._id,
      role: 'user',
      content: message,
    })

    const aiResult = await extractTransactionFromMessage(message)

    await AiMessageModel.create({
      chatId: chat._id,
      userId: auth.user._id,
      role: 'assistant',
      content: aiResult.assistantMessage,
      model: 'openai',
    })

    chat.lastMessageAt = new Date()
    await chat.save()

    return successResponse(
      {
        chatId: chat._id.toString(),
        assistantMessage: aiResult.assistantMessage,
        transactionDraft: aiResult.transactionDraft,
        insight: aiResult.insight ?? null,
      },
      {
        message: 'AI response generated successfully',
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
