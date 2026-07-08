import { Schema, model, models, type InferSchemaType, type Model } from 'mongoose'

const aiChatSchema = new Schema(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    title: {
      type: String,
      default: null,
    },
    lastMessageAt: {
      type: Date,
      required: true,
      default: Date.now,
    },
    archivedAt: {
      type: Date,
      default: null,
    },
  },
  {
    timestamps: true,
    versionKey: false,
  },
)

aiChatSchema.index({ userId: 1, lastMessageAt: -1 })

export type AiChatDocument = InferSchemaType<typeof aiChatSchema>

export const AiChatModel: Model<AiChatDocument> =
  models.AiChat || model<AiChatDocument>('AiChat', aiChatSchema)
