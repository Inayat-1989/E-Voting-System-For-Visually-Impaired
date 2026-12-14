# E-Voting System for Visually Impaired Voters — Project Rules

## Session Startup & Single Source of Truth
1. **Always read `docs/PROJECT_MASTER_CONTEXT.md` first** before exploring modules, planning features, or editing models.
2. **Always read component context/rules before editing**:
   - **Frontend (`frontend/`)**: Read `frontend/FRONTEND_STANDARDS_AND_RULES.md` before changing any UI, CSS, routing, TTS, or WebAuthn code.
   - **Backend (`backend/`)**: Read `backend/BACKEND_STANDARDS_AND_RULES.md` before changing any Django/DRF models, services, views, serializers, or settings.
3. **Never let living docs drift**: Whenever you modify architecture, database models, endpoints, user stories, or task status, immediately update:
   - `docs/PROJECT_MASTER_CONTEXT.md`
   - `docs/SPRINT_TASKS_AND_QA.md`
   - `docs/AGREED_DECISIONS.md` / `docs/USER_STORIES.md` / `docs/ARCHITECTURE_AND_MODELS_SPEC.md` (as applicable)
   - `docs/diagrams/*.mmd` (and re-render `.svg`/`.png` via `docs/diagrams/render-diagrams.ps1`)
4. For Jira & Slack sprint/scrum sync once connected, load `.agents/skills/jira-slack-scrum-sync/SKILL.md`.

## Non-Negotiable Architecture & Security Invariants
- **Ballot Anonymity (`ADR-012`)**: Use RSA blind-signed one-time ballot tokens. **NEVER** add a foreign key from `AnonymousBallot` to `Voter`, `NadraCitizen`, `VoterSession`, `VotingParticipation`, or `AdministrativeUser`.
- **Citizen vs. Election Voter (`DEC-005`)**: `NadraCitizen` stores civil-registry records (`is_disabled`, `is_deceased`); `Voter` is unique per `(election, citizen)`. `BiometricCredential` attaches to permanent `NadraCitizen` so fingerprints persist across elections. Deceased or non-disabled citizens cannot log in or vote in core MVP.
- **Biometrics (`ADR-011`)**: Use WebAuthn/FIDO2 (Fingerprint-first discoverable & CNIC-first targeted). Never store raw fingerprint images or bypass fingerprint verification.
- **Admin Governance (`ADR-013`)**: 4 roles (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`) and 3-layer sequential auth (Password -> Email OTP via Mailpit/SMTP -> PIN). Admins **cannot** delete citizens/voters, delete elections, or modify cast ballots.
- **Strict Reconciliation (`ADR-016`)**: NA vs sum(PA) count discrepancies or incomplete block mappings strictly block advancing an election out of `DRAFT`.
- **Audit Tracking**: Admin-managed operational models must inherit `core.AuditTrackedModel` (`created_at`, `created_by`, `updated_at`, `updated_by`).
- **Local-First & CSV Retention (`ADR-017/018`)**: 100% local Docker Compose (`db`, `redis`, `mailpit`, `backend`, `celery_worker`, `frontend`). Support `.csv` only and retain uploaded CSVs permanently on local server storage with path + SHA-256 checksum.
- **AI Voice & Constrained Brain Privacy (`ADR-021`)**: Dedicated `ai_assistant` app with bilingual English + Urdu TTS/STT (`web_speech` default, pluggable `piper`/`faster_whisper`), 3-tier constrained Brain (deterministic fast-path + swappable `Ollama qwen2.5` / `Gemini Flash` via `.env`), and wake-word scoped chatbot. **NEVER** persist ballot-selection transcripts, link voter identity to voice choices, or allow free-form partisan responses.
- **Tactile Standard-Keyboard & Corner-Button Navigation (`ADR-022`)**: Every voter screen must be 100% operable via ordinary laptop corner/center keys (`Space`/`Enter` center approve, `Esc` top-left back, top-right forward, bottom-right arrow keys to scroll candidates, `R` repeat, `F1` chatbot) and matching oversized corner/center UI zones, synchronized with bilingual headphone TTS instructions.
- **Production Engineering & Layered Architecture (`ADR-023`)**: Follow `docs/PRODUCTION_ENGINEERING_STANDARDS.md` on every app and endpoint: strict layered separation (`models`, `selectors`, `services`, `serializers`, `views`, `urls`, `permissions`, `tasks`, `utils`), global `StandardResultsSetPagination` (`page_size` capped at 100), `DjangoFilterBackend` + `SearchFilter` + `OrderingFilter`, `select_related`/`prefetch_related`, atomic `transaction.atomic()` + `select_for_update()` + `transaction.on_commit()` commit/rollback safety, typed custom exceptions (`core/exceptions.py`) with `X-Request-ID` correlation, bounded retries with exponential backoff & graceful fallbacks (`core/resilience.py`), Redis-backed DRF throttling, zero-warning `drf-spectacular` schemas, and PostgreSQL-aggregated analytics/chart endpoints powering a polished, full-featured Admin Portal UI with interactive graphs.
- **URL Security & Direct-Link Resilience (`ADR-023 §6`)**: Always use `SimpleRouter` (never `DefaultRouter`), enforce `UUID_LOOKUP_REGEX` on UUID ViewSets, use JSON-only DRF renderers (`JSONRenderer`) + JSON error handlers (`handler400`/`403`/`404`/`500` + `ApiNotFoundView`) + `ServiceIndexView` at `/`/`/api/v1/`, enforce security headers (`X-Content-Type-Options`, `X-Frame-Options`, `Cache-Control: no-store` on auth), and wrap the React SPA in `<ErrorBoundary>` + `<Route path="*" />` so direct link access never crashes or renders blank.
- **Mandatory Full-Pyramid Testing & Push Gate (`ADR-023 §7`)**: Every sprint MUST pass **Unit**, **Integration**, **Security & Full-URL Audit**, **Regression**, and **Live Docker PG16** checks (`ruff`, `makemigrations --check`, `spectacular --fail-on-warn`, `pytest`, `tsc -b && vite build`). **NEVER push code to `main` before full verification and explicit approval from the user.**

## Agent Collaboration Mode
- Default to **1 Lead Agent** during Sprint 1–3; only split into parallel subagents (`Backend`, `Frontend`, `QA`) after shared models & migrations are stable to avoid 3-repo submodule conflicts.
