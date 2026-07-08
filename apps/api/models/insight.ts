import { Schema, model, models, type InferSchemaType, type Model } from 'mongoose'

const insightSchema = new Schema(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    type: {
      type: String,
      enum: ['spending_trend', 'budget_warning', 'saving_tip', 'anomaly', 'summary'],
      required: true,
    },
    title: {
      type: String,
      required: true,
    },
    body: {
      type: String,
      required: true,
    },
    severity: {
      type: String,
      enum: ['info', 'warning', 'critical', 'positive'],
      required: true,
    },
    source: {
      type: String,
      enum: ['rule_engine', 'ai_model', 'manual'],
      required: true,
      default: 'ai_model',
    },
    relatedTransactionIds: {
      type: [Schema.Types.ObjectId],
      ref: 'Transaction',
      default: [],
    },
    dismissedAt: {
      type: Date,
      default: null,
    },
  },
  {
    timestamps: { createdAt: true, updatedAt: false },
    versionKey: false,
  },
)

insightSchema.index({ userId: 1, severity: 1, createdAt: -1 })
insightSchema.index({ userId: 1, type: 1, createdAt: -1 })

export type InsightDocument = InferSchemaType<typeof insightSchema>

export const InsightModel: Model<InsightDocument> =
  models.Insight || model<InsightDocument>('Insight', insightSchema)
