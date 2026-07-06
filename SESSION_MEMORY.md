# SESSION_MEMORY — FinAi

## Project Status Terakhir
Kita lagi setup struktur awal project **FinAi**.
Fokus terbaru: **Flutter iOS-only frontend + Next.js backend-only + MongoDB**.

## Keputusan Arsitektur
- `Flutter` dipakai buat frontend mobile
- Target platform mobile saat ini: **iOS only**
- `Next.js` dipakai **backend/API only**, bukan frontend web
- `MongoDB` dipakai buat database
- State management Flutter dipilih: **Riverpod**

## Yang Sudah Dibuat
### Dokumen
- `PRD.md` sudah dibuat di root project
- `ERD.md` sudah dibuat di root project

### Backend Structure
Folder backend Next.js sudah dirapikan jadi:
- `apps/api/`

Isi utama backend saat ini:
- `apps/api/app/`
- `apps/api/config/`
- `apps/api/lib/`
- `apps/api/middleware/`
- `apps/api/models/`
- `apps/api/public/`
- `apps/api/scripts/`
- `apps/api/tests/`
- `apps/api/types/`

Catatan:
- Awalnya sempat dibuat `apps/web`
- Lalu sudah direname dan dirapikan jadi `apps/api`
- Tujuan: Next.js dipakai backend/API only

### Mobile Structure
Folder Flutter mobile sudah dibuat di:
- `apps/mobile/`

Struktur mobile saat ini fokus iOS-only:
- `apps/mobile/ios/`
- `apps/mobile/lib/`
- `apps/mobile/assets/`
- `apps/mobile/test/`
- `apps/mobile/integration_test/`

Struktur internal Flutter `lib/`:
- `app/`
- `core/`
- `shared/`
- `features/`

Feature folders yang sudah dibuat:
- `apps/mobile/lib/features/splash/`
- `apps/mobile/lib/features/onboarding/`
- `apps/mobile/lib/features/auth/`
- `apps/mobile/lib/features/dashboard/`
- `apps/mobile/lib/features/transactions/`
- `apps/mobile/lib/features/receipts/`
- `apps/mobile/lib/features/analytics/`
- `apps/mobile/lib/features/budgets/`
- `apps/mobile/lib/features/ai_advisor/`
- `apps/mobile/lib/features/profile/`

Setiap feature sudah disiapkan pola layered:
- `data/`
- `domain/`
- `presentation/`

Riverpod-oriented presentation subfolders sudah dibuat di banyak feature:
- `providers/`
- `state/`
- `controllers/`
- `pages/`
- `widgets/`

## Mockup Source yang Jadi Acuan
UI source utama masih berasal dari folder:
- `stitch_remix_of_remix_of_finance_ai_tracker_ui_ux_fix/`

Penting:
Folder itu **bukan codebase Flutter/Next.js jalan**.
Itu kumpulan **mockup HTML per-screen** + design system.

Acuan desain utama:
- `stitch_remix_of_remix_of_finance_ai_tracker_ui_ux_fix/lumina_banking_system/DESIGN.md`

## Temuan Penting Sebelumnya
- Tidak ada `pubspec.yaml` di mockup source
- Tidak ada `package.json` app production di mockup source
- Tidak ada code MongoDB aktif di mockup source
- Jadi folder mockup dipakai sebagai referensi desain, bukan app yang bisa langsung run

## Tooling yang Sudah Di-install di Mac
Sudah berhasil install via terminal:
- `flutter` 3.44.4
- `cocoapods` 1.16.2

## Kondisi Flutter Doctor Terakhir
Status terakhir dari `flutter doctor`:
- Flutter: OK
- CocoaPods: OK
- Android toolchain: tidak ada, dan memang bukan fokus sekarang
- Xcode: **belum lengkap / belum full install**

Error penting terakhir:
- `xcodebuild` belum bisa dipakai karena system masih pakai `CommandLineTools`
- `simctl` belum tersedia karena full Xcode belum terpasang
- iOS simulator belum bisa dipakai sebelum full Xcode siap

## Blocker Terakhir
Blocker utama sekarang:
**Full Xcode belum terinstall**

Tanpa full Xcode:
- iOS simulator tidak bisa jalan
- `xcodebuild` tidak siap
- Flutter iOS app belum bisa dirun

## Langkah Berikutnya Setelah Balik Lagi
Urutan lanjut yang disarankan:
1. Install **Xcode** full dari App Store
2. Jalankan:
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   open -a Simulator
   flutter doctor
   ```
3. Setelah Xcode beres, lanjut scaffold file dasar Flutter
4. Lalu scaffold file dasar backend Next.js
5. Baru lanjut bikin feature/module awal

## Next Coding Tasks yang Belum Dikerjain
### Flutter
Belum dibuat file dasar seperti:
- `apps/mobile/lib/main.dart`
- `apps/mobile/lib/app/app.dart`
- `apps/mobile/lib/app/bootstrap.dart`
- `apps/mobile/lib/app/router/app_router.dart`
- `apps/mobile/lib/app/theme/app_theme.dart`
- provider placeholder Riverpod per feature

### Backend
Belum dibuat file dasar seperti:
- `apps/api/package.json`
- `apps/api/tsconfig.json`
- `apps/api/next.config.ts`
- `apps/api/.env.example`
- `route.ts` placeholder untuk endpoint API

## Endpoint Backend yang Direncanakan
- `/api/auth/signup`
- `/api/auth/login`
- `/api/auth/logout`
- `/api/auth/me`
- `/api/transactions`
- `/api/transactions/[transactionId]`
- `/api/receipts/upload`
- `/api/receipts/ocr`
- `/api/receipts/confirm-transaction`
- `/api/analytics/summary`
- `/api/analytics/categories`
- `/api/analytics/budgets`
- `/api/ai/chat`
- `/api/ai/prompts`
- `/api/profile`

## Catatan Penting Buat Lanjut Session
Kalau session error atau ke-reset, konteks terakhir yang harus diingat:
- Project bukan sedang fixing app lama
- Kita sedang **bangun struktur awal baru** berdasarkan mockup
- Frontend = Flutter iOS-only
- Backend = Next.js API-only
- Database = MongoDB
- Riverpod sudah dipilih
- Folder structure dasar sudah dibuat
- Blocker utama saat ini cuma **Xcode full belum siap**

## File Referensi Penting
- `PRD.md`
- `ERD.md`
- `SESSION_MEMORY.md`
- `stitch_remix_of_remix_of_finance_ai_tracker_ui_ux_fix/lumina_banking_system/DESIGN.md`
