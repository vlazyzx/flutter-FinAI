# ERD — FinAi

## 1. Overview
ERD ini turunan dari `PRD.md:1` dan jadi dasar schema MongoDB untuk FinAi. Model difokuskan ke V1: auth, profile, accounts, transactions, receipts, budgets, analytics support, dan AI advisor history.

## 2. Entity Relationship Summary
```text
User 1---N Account
User 1---N Transaction
User 1---N Budget
User 1---N Receipt
User 1---N AIChat
User 1---N Insight
User 1---N Session

Category 1---N Transaction
Category 1---N Budget

Account 1---N Transaction
Receipt 1---0..1 Transaction
AIChat 1---N AIMessage
Transaction N---0..1 Receipt
Insight N---0..1 Transaction
```

## 3. Collections
- `users`
- `sessions`
- `accounts`
- `categories`
- `transactions`
- `receipts`
- `budgets`
- `insights`
- `ai_chats`
- `ai_messages`

## 4. Entities

### 4.1 users
Represents authenticated product user.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `email` | string | yes | Unique, normalized lowercase |
| `passwordHash` | string | yes | Omit if later using external auth only |
| `fullName` | string | yes | Display name |
| `avatarUrl` | string | no | Profile image |
| `currency` | string | yes | Default `IDR` or user preference |
| `timezone` | string | yes | Example `Asia/Jakarta` |
| `theme` | string enum | yes | `light`, `dark`, `system` |
| `notificationsEnabled` | boolean | yes | Default `true` |
| `onboardingCompleted` | boolean | yes | Default `false` |
| `lastLoginAt` | date | no | Audit |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |
| `deletedAt` | date | no | Soft delete |

**Indexes**
- Unique: `email`
- Index: `createdAt`

---

### 4.2 sessions
Represents login session or refresh token record.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `tokenHash` | string | yes | Never store raw token |
| `deviceInfo` | object | no | Device/app metadata |
| `ipAddress` | string | no | Audit |
| `expiresAt` | date | yes | Session expiry |
| `revokedAt` | date | no | Logout / invalidation |
| `createdAt` | date | yes | Audit |

**Indexes**
- Index: `userId`
- Index: `expiresAt`
- Unique: `tokenHash`

---

### 4.3 accounts
Represents wallet, cash account, bank account, or manual balance bucket.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `name` | string | yes | Example `BCA`, `Cash`, `GoPay` |
| `type` | string enum | yes | `cash`, `bank`, `ewallet`, `credit`, `other` |
| `currency` | string | yes | Usually same as user default |
| `initialBalance` | decimal | yes | Opening balance |
| `currentBalance` | decimal | yes | Denormalized for faster dashboard |
| `color` | string | no | UI display token |
| `icon` | string | no | UI icon key |
| `isArchived` | boolean | yes | Default `false` |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |

**Indexes**
- Index: `userId`
- Compound: `userId + isArchived`

---

### 4.4 categories
Represents transaction and budget categories.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | no | Null means system default category |
| `name` | string | yes | Example `Food`, `Transport` |
| `type` | string enum | yes | `income`, `expense`, `both` |
| `icon` | string | no | UI icon key |
| `color` | string | no | UI color token |
| `isDefault` | boolean | yes | System or seed category |
| `isArchived` | boolean | yes | Default `false` |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |

**Indexes**
- Compound: `userId + type`
- Compound unique suggestion: `userId + name + type`

---

### 4.5 receipts
Represents uploaded receipt image and OCR extraction result.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `imageUrl` | string | yes | Stored image location |
| `thumbnailUrl` | string | no | Faster preview |
| `source` | string enum | yes | `camera`, `gallery`, `upload` |
| `ocrStatus` | string enum | yes | `pending`, `processing`, `completed`, `failed` |
| `ocrProvider` | string | no | Example provider name |
| `rawOcrText` | string | no | Raw extracted text |
| `parsedMerchant` | string | no | Parsed candidate |
| `parsedTotalAmount` | decimal | no | Parsed candidate |
| `parsedTransactionDate` | date | no | Parsed candidate |
| `parsedCategoryId` | ObjectId | no | Optional best guess |
| `lineItems` | array<object> | no | Optional line-level OCR |
| `confidenceScore` | number | no | 0 to 1 |
| `reviewStatus` | string enum | yes | `draft`, `confirmed`, `rejected` |
| `linkedTransactionId` | ObjectId | no | Ref `transactions._id` |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |

**Indexes**
- Index: `userId`
- Index: `ocrStatus`
- Index: `linkedTransactionId`

---

### 4.6 transactions
Core ledger record for income and expense activity.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `accountId` | ObjectId | yes | Ref `accounts._id` |
| `categoryId` | ObjectId | yes | Ref `categories._id` |
| `receiptId` | ObjectId | no | Ref `receipts._id` |
| `type` | string enum | yes | `income`, `expense` |
| `status` | string enum | yes | `draft`, `confirmed`, `deleted` |
| `amount` | decimal | yes | Positive value |
| `currency` | string | yes | Defaults from account/user |
| `merchant` | string | no | Vendor or source |
| `note` | string | no | User note |
| `transactionDate` | date | yes | Effective business date |
| `tags` | array<string> | no | Optional filter aid |
| `location` | object | no | Optional geo or text place |
| `createdBy` | string enum | yes | `manual`, `receipt_ocr`, `import`, `ai` |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |
| `deletedAt` | date | no | Soft delete |

**Indexes**
- Index: `userId`
- Compound: `userId + transactionDate`
- Compound: `userId + categoryId + transactionDate`
- Compound: `accountId + transactionDate`
- Text/search suggestion: `merchant`, `note`, `tags`

---

### 4.7 budgets
Represents budget targets per period, optionally scoped by category.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `categoryId` | ObjectId | no | Null means overall budget |
| `name` | string | yes | Example `Monthly Food Budget` |
| `periodType` | string enum | yes | `weekly`, `monthly`, `custom` |
| `startDate` | date | yes | Budget window start |
| `endDate` | date | yes | Budget window end |
| `amount` | decimal | yes | Budget target |
| `spentAmount` | decimal | yes | Denormalized cache |
| `alertThresholdPercent` | number | no | Example `80` |
| `status` | string enum | yes | `active`, `completed`, `archived` |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |

**Indexes**
- Index: `userId`
- Compound: `userId + periodType + startDate + endDate`
- Compound: `userId + categoryId + status`

---

### 4.8 insights
Represents generated financial insights for dashboard or AI support.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `type` | string enum | yes | `spending_trend`, `budget_warning`, `saving_tip`, `anomaly`, `summary` |
| `title` | string | yes | Short summary |
| `body` | string | yes | Insight detail |
| `severity` | string enum | yes | `info`, `warning`, `critical`, `positive` |
| `periodStart` | date | no | Related window |
| `periodEnd` | date | no | Related window |
| `relatedTransactionIds` | array<ObjectId> | no | Optional refs |
| `relatedBudgetId` | ObjectId | no | Optional ref |
| `source` | string enum | yes | `rule_engine`, `ai_model`, `manual` |
| `dismissedAt` | date | no | User dismissed insight |
| `createdAt` | date | yes | Audit |

**Indexes**
- Index: `userId`
- Compound: `userId + severity + createdAt`
- Compound: `userId + type + createdAt`

---

### 4.9 ai_chats
Represents chat thread between user and advisor assistant.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `userId` | ObjectId | yes | Ref `users._id` |
| `title` | string | no | Generated from first prompt |
| `lastMessageAt` | date | yes | Sort recent chats |
| `contextPeriodStart` | date | no | Optional analysis window |
| `contextPeriodEnd` | date | no | Optional analysis window |
| `createdAt` | date | yes | Audit |
| `updatedAt` | date | yes | Audit |
| `archivedAt` | date | no | Soft archive |

**Indexes**
- Index: `userId`
- Compound: `userId + lastMessageAt`

---

### 4.10 ai_messages
Represents individual messages inside AI chat thread.

| Field | Type | Required | Notes |
|---|---|---:|---|
| `_id` | ObjectId | yes | Primary key |
| `chatId` | ObjectId | yes | Ref `ai_chats._id` |
| `userId` | ObjectId | yes | Ref `users._id` |
| `role` | string enum | yes | `user`, `assistant`, `system` |
| `content` | string | yes | Message content |
| `relatedInsightIds` | array<ObjectId> | no | Insight refs |
| `relatedTransactionIds` | array<ObjectId> | no | Transaction refs |
| `model` | string | no | LLM model used |
| `tokenUsage` | object | no | Prompt/completion counts |
| `createdAt` | date | yes | Audit |

**Indexes**
- Index: `chatId`
- Compound: `chatId + createdAt`
- Index: `userId`

## 5. Relationship Details

### User → Account
- One user can have many accounts
- Account belongs to exactly one user

### User → Transaction
- One user can have many transactions
- Transaction belongs to exactly one user

### Account → Transaction
- One account can contain many transactions
- Transaction must belong to one account

### Category → Transaction
- One category can classify many transactions
- Transaction must belong to one category in V1

### Receipt → Transaction
- One receipt may produce zero or one confirmed transaction
- One transaction may optionally reference one receipt

### Category → Budget
- One category can have many budgets over time
- Budget may be category-specific or global if `categoryId = null`

### User → AIChat → AIMessage
- One user can own many chat threads
- One chat thread can contain many messages

### Insight ↔ Transaction
- One insight can reference many related transactions
- Transaction can appear in multiple insights
- In MongoDB, store related transaction IDs inside `insights`

## 6. Mermaid ER Diagram
```mermaid
erDiagram
    USERS ||--o{ SESSIONS : has
    USERS ||--o{ ACCOUNTS : owns
    USERS ||--o{ CATEGORIES : customizes
    USERS ||--o{ TRANSACTIONS : records
    USERS ||--o{ RECEIPTS : uploads
    USERS ||--o{ BUDGETS : sets
    USERS ||--o{ INSIGHTS : receives
    USERS ||--o{ AI_CHATS : opens
    USERS ||--o{ AI_MESSAGES : sends

    ACCOUNTS ||--o{ TRANSACTIONS : contains
    CATEGORIES ||--o{ TRANSACTIONS : classifies
    CATEGORIES ||--o{ BUDGETS : scopes
    RECEIPTS o|--o| TRANSACTIONS : becomes
    AI_CHATS ||--o{ AI_MESSAGES : contains
```

## 7. Denormalization Notes
MongoDB cocok untuk selective denormalization. Suggested caches:
- `accounts.currentBalance` from confirmed transactions
- `budgets.spentAmount` from matching expense transactions in period
- `ai_chats.lastMessageAt` from latest `ai_messages`
- optional dashboard summary cache later if analytics expensive

## 8. Validation Rules
- `amount > 0` for all transactions and budgets
- `transaction.type` must align with allowed category type
- `receipt.linkedTransactionId` and `transaction.receiptId` should stay consistent
- `budget.endDate >= budget.startDate`
- `session.expiresAt > createdAt`
- soft-deleted records should not appear in normal queries

## 9. Audit and Security Notes
- Never store raw password or raw refresh token
- Hash passwords with strong algorithm
- Hash refresh tokens before persistence
- Add `createdAt` and `updatedAt` to all mutable collections
- Prefer soft delete for finance records
- Restrict all queries by `userId`

## 10. V2 Candidates
- `attachments` for generic file uploads
- `recurring_transactions`
- `goals` for savings target tracking
- `notifications`
- `bank_connections`
- `households` for shared finances

## 11. Next Schema Step
After ERD approved:
1. Convert ERD to Mongoose or Prisma Mongo schema
2. Define API DTO and validation schema
3. Scaffold monorepo packages and apps
