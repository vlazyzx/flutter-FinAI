import { Schema, model, models, type InferSchemaType, type Model } from 'mongoose'

const transactionSchema = new Schema(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    accountId: {
      type: Schema.Types.ObjectId,
      ref: 'Account',
      default: null,
    },
    categoryId: {
      type: Schema.Types.ObjectId,
      ref: 'Category',
      default: null,
    },
    receiptId: {
      type: Schema.Types.ObjectId,
      ref: 'Receipt',
      default: null,
    },
    type: {
      type: String,
      enum: ['income', 'expense'],
      required: true,
    },
    status: {
      type: String,
      enum: ['draft', 'confirmed', 'deleted'],
      default: 'confirmed',
    },
    amount: {
      type: Number,
      required: true,
    },
    currency: {
      type: String,
      required: true,
      default: 'IDR',
    },
    merchant: {
      type: String,
      default: null,
    },
    note: {
      type: String,
      default: null,
    },
    transactionDate: {
      type: Date,
      required: true,
      default: Date.now,
    },
    tags: {
      type: [String],
      default: [],
    },
    createdBy: {
      type: String,
      enum: ['manual', 'receipt_ocr', 'import', 'ai'],
      default: 'manual',
    },
    deletedAt: {
      type: Date,
      default: null,
    },
  },
  {
    timestamps: true,
    versionKey: false,
  },
)

transactionSchema.index({ userId: 1, transactionDate: -1 })
transactionSchema.index({ userId: 1, categoryId: 1, transactionDate: -1 })

export type TransactionDocument = InferSchemaType<typeof transactionSchema>

export const TransactionModel: Model<TransactionDocument> =
  models.Transaction || model<TransactionDocument>('Transaction', transactionSchema)
