# AGENTS.md — LifeOS Agent Goals, Boundaries & Anti-Hallucination Rules

> **Scope:** Applies to the entire `LifeOs` repository.  
> **Authoritative Specs:** Always read [docs/PRD.md](docs/PRD.md) and [docs/AGENT_GUARDRAILS.md](docs/AGENT_GUARDRAILS.md) before designing or editing code.  
> **Source Documents:** `2450081087_PanjiSetiadarma_SRS_LifeOS.pdf` (SRS) & `2450081087_PanjiSetiadarma_SDD_LifeOS.pdf` (SDD).

---

## 1. Agent Goals (Primary Objectives)

1. **Build Strictly to Spec (v1.0 MVP):** Implement only features traced to `FR-*` and `TC-01..TC-12` in `docs/PRD.md`.
2. **Preserve Clean Architecture:** Enforce feature-based modularity (`lib/features/<module>/{presentation,application,domain,data}`) and inward-only dependencies (`Presentation -> Application -> Domain <- Data`).
3. **Guarantee Offline-First & Data Sovereignty:** 100% of v1.0 core functionality must operate without network access using encrypted local SQLite (`Drift` + `SQLCipher AES-256`).
4. **Meet Performance & Quality SLAs:** Target <= 300ms UI actions, < 2.5s cold start (< 2s lock screen), < 300ms budget aggregation, < 500ms tracker aggregation at 10,000 rows (paginated 50/page), 60 fps scrolling, <= 200MB RAM, <= 40MB APK, and >= 48dp touch targets.
5. **Maintain Verifiable Correctness:** Every change must pass `flutter analyze` and relevant `flutter test` suites (unit, in-memory repository, widget) with zero unverified claims.

---

## 2. Hard Scope Boundaries (DO NOT DRIFT)

### 2.1 Forbidden in v1.0 (Phase 2 Out-of-Scope)
Do **NOT** implement, scaffold network endpoints for, or suggest adding these in v1.0 unless explicitly instructed by the user:
- Cloud synchronization, multi-device sync, or REST/Firebase backend clients (keep only `UUID v4`, `created_at`, `updated_at`, `deleted_at` columns & repository interfaces for Phase 2 readiness).
- Multi-user collaboration or shared workspaces.
- Conversational AI Assistant / Hermes Agent (`FR-AI-01`).
- Calculated/formula columns in Custom Tracker.
- Online Custom Tracker template sharing/catalog.
- Direct bank, e-wallet, or payment gateway API integrations.
- Two-way OS calendar synchronization.
- Official Web or iOS release targets (keep `domain/` and `data/` platform-agnostic for future iOS portability, but target Android API 26–34 first).

### 2.2 Deferred Visual Theme & Color Lock
- **CRITICAL:** The user explicitly deferred color palettes, custom visual tokens, and styling variants ("tema warna dan lain lain nanti saya tambahkan lagi").
- Do **NOT** invent a final brand color palette or hardcode hex color literals inside feature widgets.
- All colors/text styles MUST route through `lib/core/theme/app_theme.dart` (currently a neutral Material 3 placeholder). Wait for user specification before finalizing theme colors or implementing the 8-bit Pixel style variant.

### 2.3 Approved Technology Stack Lock
Use **only** the SRS/SDD-sanctioned stack unless explicitly approved by the user:
- **Framework:** Flutter / Dart (`Material 3`)
- **State Management & DI:** `flutter_riverpod` (`AsyncNotifier`, `AsyncValue.guard`, Provider injection)
- **Routing:** `go_router` (13 routes defined in `docs/PRD.md` Section 5.3)
- **Local DB & Encryption:** `drift` + `sqlcipher_flutter_libs` (`WAL` mode, `PRAGMA foreign_keys = ON`)
- **Secure Storage & Biometrics:** `flutter_secure_storage` (Android Keystore), `local_auth`
- **Notifications:** `flutter_local_notifications` (`exact-allow-while-idle`)
- **Charts, Export & Media:** `fl_chart`, `pdf`, `printing`, `share_plus`, `file_picker`, `image_picker`, `intl`
- Do **NOT** swap in unapproved alternatives (e.g., Bloc, GetX, Hive, Isar, raw sqflite, `dio`/`http` in v1.0).

---

## 3. Architecture, Data & Security Rules (Non-Negotiable)

1. **Pure Domain Layer:** Files in `lib/features/*/domain/` MUST be pure Dart. NEVER import `flutter/*`, `drift`, `flutter_riverpod`, `go_router`, or `flutter_secure_storage` in `domain/`.
2. **No DB/Logic in Presentation:** Files in `presentation/` MUST ONLY render state (`AsyncValue`) and dispatch intents to `application/` controllers. NEVER access Drift DAOs, SQLite, or secure storage from widgets.
3. **Atomic Multi-Table Writes:** Any write touching >1 table (e.g., save transaction + update wallet balance + recalculate budget + schedule notification, or paired transfer entries, or EAV record + values) MUST run inside a single Drift `transaction()`.
4. **Hybrid DB & EAV Discipline:** Use fixed relational tables for finance/activity (`users`, `wallets`, `categories`, `transactions`, `budgets`, `schedules`, `goals`, `notifications`, `app_settings`) and EAV tables (`trackers`, `tracker_fields`, `tracker_records`, `tracker_values`) with `ON DELETE CASCADE` for Custom Tracker. Validate EAV values at both UI and repository/data layers (`NFR-SAFE-09`). Financial/tracker deletions affecting history require soft delete (`diarsipkan` / `deleted_at`) and 30-day recovery + double confirmation on tracker deletion (`NFR-SAFE-05`).
5. **Security & Zero Sensitive Logging:**
   - NEVER store plaintext PIN/password or DB encryption keys in `lifeos.db`, `SharedPreferences`, config files, or source code.
   - NEVER log transaction amounts, notes, tracker values, emails, or PINs (`NFR-SAFE-07`).
   - Always perform an automatic pre-restore backup (`NFR-SAFE-06`) and schema migration backup (`NFR-SAFE-10`).
6. **UI/Localization Defaults:** All user-facing UI text must be in Bahasa Indonesia (default currency `IDR`, date `dd/mm/yyyy`, week starts `Senin`), supporting >= 48x48 dp touch targets, >= 12 sp min text, and 130% font scaling without clipping.

---

## 4. Anti-Hallucination Protocol (Mandatory)

1. **Read Before Assuming:** Before writing or referencing any file, symbol, table column, package API, or route, read the actual file (`docs/PRD.md`, `pubspec.yaml`, target Dart files). Never invent package versions, class names, or API signatures from memory.
2. **Respect SRS vs SDD Reconciliation:** Whenever SRS and SDD differ (e.g., PBKDF2-SHA256 6-digit PIN vs Argon2id password, 60s vs 30s lockout, 14 vs 11 tracker column types, Indonesian vs English table/column names), follow the baseline in `docs/PRD.md` Section 6. If an ambiguity blocks implementation or lacks user confirmation (e.g., Excel export library choice, exact recovery question UX, theme colors), **STOP and ask the user** instead of guessing.
3. **Verify Before Claiming:** Never state that code compiles, `flutter analyze` is clean, tests pass, or performance targets are met unless you ran the exact command after your final edit and observed the full passing output.
4. **No Scope Creep or Silent Edits:** Work only on the requested module/task. Do not relax assertions, skip failing tests, or weaken security/validation rules to make a check pass.
5. **Report Blockers Honestly:** If a tool, SDK, emulator, or dependency blocks progress, report the exact error and gap; never fabricate workarounds.
