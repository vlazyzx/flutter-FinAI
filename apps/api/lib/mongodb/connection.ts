import mongoose from 'mongoose'
import { env } from '@/config/env'

const globalForMongoose = globalThis as typeof globalThis & {
  __mongooseCache__?: {
    conn: typeof mongoose | null
    promise: Promise<typeof mongoose> | null
  }
}

const mongooseCache = globalForMongoose.__mongooseCache__ || {
  conn: null,
  promise: null,
}

globalForMongoose.__mongooseCache__ = mongooseCache

export async function connectToDatabase() {
  if (mongooseCache.conn) {
    return mongooseCache.conn
  }

  if (!mongooseCache.promise) {
    mongooseCache.promise = mongoose.connect(env.mongodbUri, {
      autoIndex: true,
      bufferCommands: false,
    })
  }

  mongooseCache.conn = await mongooseCache.promise

  return mongooseCache.conn
}
