import { Schema, model, models, type InferSchemaType, type Model } from 'mongoose'

const aiMessageSchema = new Schema(
  {
    chatId: {
      type: Schema.Types.ObjectId,
      ref: 'AiChat',
      required: true,
      index: true,
    },
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    role: {
      type: String,
      enum: ['user', 'assistant', 'system'],
      required: true,
    },
    content: {
      type: String,
      required: true,
    },
    relatedTransactionIds: {
      type: [Schema.Types.ObjectId],
      ref: 'Transaction',
      default: [],
    },
    model: {
      type: String,
      default: null,
    },
  },
  {
    timestamps: { createdAt: true, updatedAt: false },
    versionKey: false,
  },
)

aiMessageSchema.index({ chatId: 1, createdAt: 1 })
aiMessageSchema.index({ userId: 1 })

export type AiMessageDocument = InferSchemaType<typeof aiMessageSchema>

export const AiMessageModel: Model<AiMessageDocument> =
  models.AiMessage || model<AiMessageDocument>('AiMessage', aiMessageSchema)
