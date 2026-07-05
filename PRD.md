# PRD — FinAi

## 1. Overview
FinAi is a personal finance product focused on helping users track transactions, scan receipts, understand spending patterns, and receive AI-powered financial guidance. Current assets in this folder are UI mockups and design references that should be translated into a production application stack using Flutter for mobile, Next.js for web and backend surfaces, and MongoDB for persistent storage.

## 2. Problem Statement
Many users struggle to maintain clear visibility into daily spending, budget adherence, and financial trends. Existing tools often feel either too manual, too complex, or too generic. FinAi aims to reduce friction by combining fast transaction management, receipt capture, analytics, and conversational AI guidance in a premium, mobile-first experience.

## 3. Vision
Build a premium, modern, mobile-first finance experience that gives users confidence, clarity, and control over personal money management.

## 4. Goals
- Help users record income and expenses quickly
- Reduce manual entry with receipt scanning
- Show clear balance, trends, and category insights
- Support budgeting and spending discipline
- Provide actionable AI-based financial suggestions
- Deliver consistent experience across mobile and web

## 5. Non-Goals
- Bank-grade core banking functionality
- Real-time card issuing or payment processing
- Multi-country tax filing support in V1
- Full accounting features for enterprises
- Investment trading in V1

## 6. Target Users
### Primary Users
- Students and young professionals
- Freelancers managing mixed income and expenses
- Users who want lightweight but polished personal finance tracking

### Secondary Users
- Household users tracking shared spending
- Power users wanting deeper analytics on web

## 7. Product Scope
### In Scope for V1
- Authentication and profile management
- Dashboard with total balance and recent activity
- Income and expense transaction CRUD
- Transaction detail and edit flows
- Receipt scanner with OCR-assisted draft transaction creation
- Budget and analytics views
- AI advisor chat for financial guidance
- Mobile-first app with web dashboard support
- MongoDB-backed user and finance data storage

### Out of Scope for V1
- Direct bank account aggregation
- Peer-to-peer payments
- Full offline-first sync conflict resolution
- Family/multi-tenant organization billing

## 8. Source Mockups to Product Modules
| Mockup Folder | Product Module | Target App Surface |
|---|---|---|
| `splash_screen_centered_logo` | Splash / boot flow | Flutter |
| `2._welcome_screen` | Welcome / onboarding | Flutter, Next.js |
| `3._login_screen_centered` | Sign in | Flutter, Next.js |
| `create_your_account_professional` | Sign up | Flutter, Next.js |
| `8._dashboard_home_interconnected` | Main dashboard | Flutter |
| `dashboard_home_multi_action_nav` | Dashboard variant / nav shell | Flutter, Next.js |
| `transactions_history_aligned_nav` | Transaction history | Flutter, Next.js |
| `12._transaction_detail` | Transaction detail | Flutter, Next.js |
| `13._edit_transaction` | Edit transaction | Flutter, Next.js |
| `14._receipt_scanner_interconnected` | Receipt scanner | Flutter |
| `financial_analytics_multi_action_nav` | Analytics overview | Flutter, Next.js |
| `financial_analytics_budget_analysis_interconnected` | Budget analysis | Flutter, Next.js |
| `ai_advisor_chat_aligned_nav` | AI advisor chat | Flutter, Next.js |
| `menu_profile_desktop_redesign` | Profile / settings / desktop account | Next.js |
| `lumina_banking_system` | Design system / tokens | Shared |

## 9. Core User Flows
### 9.1 Onboarding and Auth
1. User opens app
2. User sees splash and welcome flow
3. User signs up or signs in
4. User lands on dashboard

### 9.2 Add Transaction
1. User taps income or expense action
2. User fills amount, category, date, note, and account
3. User saves transaction
4. Dashboard and analytics update

### 9.3 Receipt Scan
1. User opens scanner
2. User captures receipt image
3. OCR extracts merchant, amount, date, and line items if available
4. App creates draft transaction
5. User reviews and confirms

### 9.4 Review Spending
1. User opens dashboard or analytics
2. User sees balance, trends, and category breakdown
3. User drills into transaction history or detail views

### 9.5 AI Guidance
1. User opens AI advisor
2. User asks a finance question or requests suggestion
3. AI uses user transaction and budget context
4. App returns concise advice, insight, or warning

## 10. Feature Requirements
### 10.1 Authentication
- Email and password sign up
- Email and password sign in
- Session handling
- Logout
- Optional social login reserved for later phase
- Profile setup with name and avatar

### 10.2 Dashboard
- Total balance card
- Monthly profit/spending indicators
- Quick actions for income, expense, receipt scan, AI advisor
- Smart insights card
- Recent transactions preview
- Bottom navigation shell

### 10.3 Transactions
- Create income transaction
- Create expense transaction
- Transaction list with filters
- Transaction detail page
- Edit and delete transaction
- Category chips and merchant/vendor display
- Search by merchant, category, or note

### 10.4 Receipt Scanner
- Camera-based receipt capture in Flutter
- Gallery import fallback
- OCR processing service
- Extracted fields shown in confirmation form
- Save as transaction with receipt image attachment

### 10.5 Analytics and Budgets
- Spending by category
- Income vs expense summary
- Budget vs actual comparison
- Period filters: weekly, monthly, custom range
- Trend cards and chart summaries

### 10.6 AI Advisor
- Chat interface
- Suggested prompts
- Contextual recommendations from user finance data
- Budget warnings and spending pattern observations
- Safe fallback response when data insufficient

### 10.7 Profile and Settings
- Personal profile
- Currency preference
- Notification settings
- Theme preference
- Privacy and data controls

## 11. Platform Requirements
### 11.1 Flutter Mobile App
- Primary end-user product surface
- iOS and Android support
- Receipt scanner access to camera and gallery
- Smooth mobile navigation and safe-area handling

### 11.2 Next.js Web App
- Responsive dashboard and profile experience
- Better support for analytics detail and desktop workflows
- Shared auth and API ecosystem with mobile

### 11.3 Backend and Database
- Next.js API routes or backend services for auth, CRUD, analytics, AI orchestration, and OCR orchestration
- MongoDB as system of record
- Clear collection schemas and validation layer

## 12. Proposed Information Architecture
### Mobile Modules
- Auth
- Dashboard
- Transactions
- Receipt Scanner
- Analytics
- AI Advisor
- Profile

### Web Modules
- Auth
- Dashboard
- Transactions
- Analytics
- AI Advisor
- Profile / Settings

## 13. Functional Requirements by Data Entity
### User
- Create account
- Store basic profile and preferences
- Associate all finance records to user

### Account
- Support one or more financial accounts or wallets
- Store account name, type, currency, balance snapshot

### Transaction
- Store amount, type, category, merchant, note, date, account, receipt link
- Support status for draft vs confirmed

### Budget
- Store category or overall budget target by period
- Calculate actual spending against target

### Receipt
- Store image reference, OCR raw output, parsed fields, confidence indicators

### AI Chat
- Store prompt history, response history, created timestamps, optional insight references

## 14. Suggested MongoDB Collections
- `users`
- `accounts`
- `transactions`
- `budgets`
- `receipts`
- `ai_chats`
- `insights`
- `categories`
- `sessions` or auth provider tables if needed by auth solution

## 15. API Surface
### Auth
- `POST /api/auth/signup`
- `POST /api/auth/login`
- `POST /api/auth/logout`
- `GET /api/auth/me`

### Transactions
- `GET /api/transactions`
- `POST /api/transactions`
- `GET /api/transactions/:id`
- `PATCH /api/transactions/:id`
- `DELETE /api/transactions/:id`

### Receipts
- `POST /api/receipts/upload`
- `POST /api/receipts/ocr`
- `POST /api/receipts/confirm-transaction`

### Analytics
- `GET /api/analytics/summary`
- `GET /api/analytics/categories`
- `GET /api/analytics/budgets`

### AI
- `POST /api/ai/chat`
- `GET /api/ai/prompts`

### Profile
- `GET /api/profile`
- `PATCH /api/profile`

## 16. UX and Design Principles
Design translation should follow `lumina_banking_system/DESIGN.md`.

Key principles:
- Premium modern mobile aesthetic
- Minimalism with tactile depth
- Confidence, clarity, and control as emotional outcome
- Inter typography
- Soft card surfaces, rounded geometry, layered shadows
- Mobile-first layout with responsive tablet and desktop expansion
- Accessible primary actions and bottom navigation

## 17. Success Metrics
### Product Metrics
- Daily and monthly active users
- Transaction creation completion rate
- Receipt scan to confirmed transaction conversion rate
- Budget setup rate
- AI advisor engagement rate
- 7-day and 30-day retention

### UX Metrics
- Time to first recorded transaction
- Time to confirm scanned receipt
- Error rate in transaction creation flow
- OCR correction rate

## 18. Risks and Dependencies
### Risks
- OCR accuracy may vary by receipt quality
- AI recommendations may be weak without enough transaction history
- Scope may expand too fast if both mobile and web built in parallel without shared contracts

### Dependencies
- OCR provider or self-hosted OCR pipeline
- AI provider for conversational insights
- MongoDB deployment
- Auth solution
- Shared design token strategy between Flutter and Next.js

## 19. Technical Recommendations
- Use monorepo structure for shared contracts and tokens
- Keep business logic and validation centralized where possible
- Define API contracts before UI integration
- Translate design tokens from `lumina_banking_system/DESIGN.md` into Flutter theme and Next.js token layer
- Start with mobile-first delivery, then expand desktop depth on web

## 20. Proposed Repository Structure
```text
/apps
  /mobile        # Flutter app
  /web           # Next.js web app
  /api           # Optional separate backend if not using web/api only
/packages
  /shared        # types, constants, validation schemas
  /design-tokens # color, spacing, typography tokens
  /config        # lint, tsconfig, tooling presets
```

## 21. Delivery Phases
### Phase 1
- Design tokens
- Auth flow
- App shell and navigation
- Base dashboard

### Phase 2
- Transaction CRUD
- Transaction history
- Detail and edit flows

### Phase 3
- Receipt scan capture
- OCR integration
- Draft transaction confirmation

### Phase 4
- Analytics dashboard
- Budget creation and tracking

### Phase 5
- AI advisor chat
- Contextual recommendations
- Profile and settings polish

### Phase 6
- QA hardening
- Performance optimization
- Release preparation

## 22. Open Questions
- Should backend live inside Next.js or in a separate service?
- Should MongoDB access use Mongoose or Prisma MongoDB?
- Which Flutter state management should be standard: Riverpod or Bloc?
- Which OCR provider should be used for receipt extraction?
- Which AI provider should be used for advisory chat and insights?
- Is web app user-facing only, or also intended for admin operations later?

## 23. Immediate Next Steps
1. Approve PRD scope
2. Finalize monorepo structure
3. Define database schema and API contracts
4. Convert design system into shared tokens
5. Scaffold Flutter and Next.js apps
6. Build auth and dashboard first
