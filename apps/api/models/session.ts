import { Schema, model, models, type InferSchemaType, type Model } from 'mongoose'

const sessionSchema = new Schema(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    tokenHash: {
      type: String,
      required: true,
      unique: true,
    },
    deviceInfo: {
      platform: {
        type: String,
        default: null,
      },
      appVersion: {
        type: String,
        default: null,
      },
      deviceName: {
        type: String,
        default: null,
      },
      userAgent: {
        type: String,
        default: null,
      },
    },
    ipAddress: {
      type: String,
      default: null,
    },
    expiresAt: {
      type: Date,
      required: true,
    },
    revokedAt: {
      type: Date,
      default: null,
    },
  },
  {
    timestamps: { createdAt: true, updatedAt: false },
    versionKey: false,
  },
)

sessionSchema.index({ userId: 1 })
sessionSchema.index({ expiresAt: 1 })
sessionSchema.index({ userId: 1, revokedAt: 1 })

export type SessionDocument = InferSchemaType<typeof sessionSchema>

export const SessionModel: Model<SessionDocument> =
  models.Session || model<SessionDocument>('Session', sessionSchema)
