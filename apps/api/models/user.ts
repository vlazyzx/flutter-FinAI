import { Schema, model, models, type InferSchemaType, type Model } from 'mongoose'

const userSchema = new Schema(
  {
    email: {
      type: String,
      required: true,
      unique: true,
      lowercase: true,
      trim: true,
    },
    passwordHash: {
      type: String,
      required: true,
    },
    fullName: {
      type: String,
      required: true,
      trim: true,
      maxlength: 100,
    },
    avatarUrl: {
      type: String,
      default: null,
    },
    currency: {
      type: String,
      required: true,
      default: 'IDR',
    },
    timezone: {
      type: String,
      required: true,
      default: 'Asia/Jakarta',
    },
    theme: {
      type: String,
      enum: ['light', 'dark', 'system'],
      default: 'system',
    },
    notificationsEnabled: {
      type: Boolean,
      default: true,
    },
    onboardingCompleted: {
      type: Boolean,
      default: false,
    },
    lastLoginAt: {
      type: Date,
      default: null,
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

userSchema.index({ createdAt: 1 })

export type UserDocument = InferSchemaType<typeof userSchema>

export const UserModel: Model<UserDocument> =
  models.User || model<UserDocument>('User', userSchema)
