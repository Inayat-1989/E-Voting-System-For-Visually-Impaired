# Project Master Context (Single Source of Truth)

> [!IMPORTANT]
> **Read This File First.** Every new agent, developer session, or continuation should read this file first before inspecting individual modules. Whenever a design decision, model, sprint task, or user story changes, update this file and the linked tracking docs immediately—**never let them go outdated**.

- **Project Name**: E-Voting System for Visually Impaired Voters
- **Repository Root**: `E-Voting-System-For-Visually-Impaired/` (superproject)
- **Living Docs & Diagrams Directory**: `E-Voting-System-For-Visually-Impaired/docs/` (mirrored to `workspace/docs/`)
- **Submodules**: `backend/` (`FYP-Backend`) and `frontend/` (`FYP-Frontend`)
- **Last Updated**: 2026-12-10
- **Jira Project**: `FYP 2026` (Key: **`F2`**, Board: `F2 board`, Site: `umt-team-qmuvu6ri.atlassian.net`)
- **Team**: **Inayat Ullah** (Architecture & Design, Full-Stack Development, AI Brain/STT/TTS/Chatbot & Tactile Accessibility Lead), **UZAIR AMIN** (FYP Document Creation & Formatting — `F2-43`/`45`/`46`)
- **Current Phase**: **Sprint 1 Complete & Verified** (All ADRs `ADR-011`–`ADR-022` locked, including Bilingual AI Voice/STT/TTS/Constrained Brain, Wake-Word Chatbot, and Tactile Standard-Keyboard/Corner-Button Navigation; Docker Compose stack, PostgreSQL migrations, `ruff`, `pytest`, Vite TS build, and live UI verified) -> **Ready for Sprint 2** (`accounts` 4-tier RBAC & 3-layer admin auth) + **Parallel AI Track (`ai_assistant`)**

---

## 1. Mission & FYP Scope Calibration

- **Primary Goal**: Build a well-engineered, accessible, API-first E-Voting system for a **Final Year Project (FYP)** with live demo voting during the final defense presentation on a laptop (100% local: laptop acts as server + client Web UI + built-in fingerprint scanner).
- **Engineering Bar**: Production-oriented core (clean relational DB schema with `created_by`/`updated_by` tracking, real RSA blind-signature ballot anonymity, real WebAuthn fingerprint auth, robust `.csv` upload & error handling, working Admin Portal to inspect data, 3-layer admin auth, strict NA/PA reconciliation, automated tests) without cloud hosting, AWS/S3, statutory ECP certification, or multi-format file parsers.
- **Initial Voter Scope**: **Disabled / visually impaired citizens only** (`NadraCitizen.is_disabled = True`, `is_deceased = False`, `civil_status = ACTIVE`). Non-disabled voters are deferred (`DEF-001`).
- **AI Voice, Constrained Brain & Chatbot Scope (`ADR-021`)**: Promoted into **Core MVP** — seamless **English + Urdu** headphone TTS, STT (`web_speech` / `faster_whisper`), 3-tier **Constrained AI Brain** (`Deterministic Fast-Path` + swappable `Ollama qwen2.5:1.5b/3b` or `Gemini Flash` via `.env`), and always-on wake-word (`"hey"` / `"chatbot"` / `"madad"`) scoped voice assistant with **zero ballot transcript logging** (`ADR-012` preserved).

---

## 2. Locked-In Architectural & Domain Decisions (Summary)

| Area | Locked Decision | Details / Reference |
|---|---|---|
| **Target Deployment (ADR-020)** | **100% Local FYP Defense Demo** | Laptop server + Web UI + laptop fingerprint sensor. No cloud/AWS, no statutory ECP/NADRA APIs. See [AGREED_DECISIONS.md](AGREED_DECISIONS.md) |
| **Ballot Anonymity (ADR-012)** | **RSA Blind-Signed One-Time Ballot Tokens** | Client blinds random token -> server locks `VotingParticipation` + signs blinded token -> client unblinds & casts to unauthenticated endpoint -> `AnonymousBallot` stores unlinked vote + unique `token_hash`. |
| **Biometric Auth (ADR-011)** | **WebAuthn/FIDO2 (Laptop Fingerprint Sensor)** | `BiometricCredential` attached to `NadraCitizen` (works across elections). Supports **both** Fingerprint-first (discoverable) and CNIC-first -> fingerprint verification, guided pre-voting screen, and timed session middleware. |
| **Citizen vs Voter Data** | **Separate `NadraCitizen` & per-election `Voter`** | `NadraCitizen` holds CSV civil-registry records (`is_disabled`, `is_deceased`). `Voter` is unique per `(election, citizen)`—materialized per election (e.g., 20 citizens × 3 elections = 60 `Voter` rows). Deceased citizens cannot log in or vote. |
| **CSV & Retention (ADR-018)** | **CSV-only + Permanent Local File Retention** | Robust header/row validation, `ImportRowError` UI, safe re-upload into `NadraCitizen` (deceased checks). Uploaded CSVs are **never discarded**—saved locally on server with path + SHA-256 checksum for backtracking. |
| **Admin Auth (ADR-013)** | **3-Layer Auth: Password -> Email OTP -> PIN** | Password + Email OTP (local **Mailpit** container in Docker Compose, optional SMTP via `.env`) + PIN (editable in dashboard). |
| **Admin Roles & Guardrails** | **4-Tier RBAC + Strict Immutability** | 1) `CREATOR_SUPERUSER`, 2) `SUPER_ADMIN` (manages admins/OTPs/PINs), 3) `ELECTION_MANAGER` (elections, CSVs, results), 4) `VIEWER` (read-only). **Forbidden**: deleting voters/citizens, deleting elections, altering cast votes. |
| **Scheduling (ADR-014)** | **Early Creation + Schedule Window + DB Lock** | Early creation allowed; opens/closes by `scheduled_start_at`/`scheduled_end_at` (UTC + timezone). Single active `OPEN` election enforced in PostgreSQL. Configurable lead time (`MIN_ELECTION_LEAD_HOURS`, `0` in demo, `24` in prod). |
| **Polling & Reconciliation (ADR-015/016)** | **Serial Ranges + Strict NA/PA Blocking** | Configurable `PollingStationSerialRange` (default 100-voter ranges). Every block maps to both NA & PA; any NA vs sum(PA) count mismatch **blocks** election scheduling with an error to fix source data first. |
| **Core Stack & Hosting (ADR-017/019)** | **Local Docker Compose + API-first + TTS Metadata** | Django 6.x + DRF + PostgreSQL 16 + Redis + Celery + Mailpit + local volume storage. Backend returns TTS metadata; Frontend uses React + Vite + TypeScript + Web Speech API. |
| **Tracking Metadata** | **Full `created_by`/`updated_by` Audit Fields** | All admin-managed models inherit `created_at`, `created_by`, `updated_at`, `updated_by` + `AuditEvent` logs (excluding `AnonymousBallot` voter links). |
| **AI Voice & Brain (ADR-021)** | **Bilingual TTS/STT + 3-Tier Constrained Brain + Scoped Chatbot** | Dedicated `ai_assistant` app: <5 ms deterministic English/Urdu fast-path + swappable `Ollama (qwen2.5)` / `Gemini Flash` JSON-constrained router + `web_speech`/`faster_whisper` STT + `web_speech`/`piper` TTS + wake-word chatbot. **Zero-PII / zero-logging on ballot selections.** |
| **Tactile Navigation (ADR-022)** | **Standard-Keyboard & 5-Zone Corner/Center Button Controls** | No specialized Braille keypad needed: Big Center (`Space`/`Enter`) = Approve/Confirm, Top-Left (`Esc`) = Back, Top-Right (`Backspace`/Next) = Forward, Bottom-Right (`Arrow` keys) = Scroll options, `R` = Repeat, `F1` = Chatbot — mirrored as oversized high-contrast corner/center UI buttons with bilingual headphone TTS instructions. |

---

## 3. Current Codebase State

- `backend/` (`FYP-Backend` submodule): Split `config/settings/` (`base`, `development`, `testing`, `production`), `config/celery.py`, `/api/v1/health/`, `/api/docs/` (`drf-spectacular`), `core/` (`UUIDTimeStampedModel`, `AuditTrackedModel`, `enums`, `validators`, `exceptions`), `audit/` (`AuditEvent`), `accounts/` (`AdministrativeUser`), `requirements.txt` & `requirements-dev.txt`, `Dockerfile`, `.github/workflows/backend-ci.yml`.
- `frontend/` (`FYP-Frontend` submodule): React 19 + Vite + TypeScript starter (`src/vite-env.d.ts`, `src/api/client.ts`, `src/accessibility/tts.ts`, `src/accessibility/webauthn.ts`, `AdminShell.tsx`, `GuidedPreVotingPage.tsx`, `Dockerfile`).
- `compose.yaml`, `.env.example`, `.gitignore`, & `.vscode/` (`extensions.json` + `settings.json`): Configured and verified for `db` (PostgreSQL 16), `redis`, `mailpit`, `backend`, `celery_worker`, `frontend`.
- **Sprint 1 Verification Complete**: Generated initial `accounts`/`audit` migrations, passed `ruff check` (0 errors), passed `pytest` (7/7 on SQLite & PostgreSQL 16), passed `tsc -b && vite build`, and verified live `docker compose up --build` (`http://localhost:5173`, `/api/v1/health/`, `/api/docs/`, Mailpit `:8025`). Ready to start **Sprint 2**.

---

## 4. Document Map (Living Docs in `docs/`)

| File | Purpose | Update Trigger |
|---|---|---|
| [PROJECT_MASTER_CONTEXT.md](PROJECT_MASTER_CONTEXT.md) | Single-read master context & codebase state | Every decision, sprint milestone, or schema change |
| [AGREED_DECISIONS.md](AGREED_DECISIONS.md) | Formal ADR log (Locked & Deferred) | Every architecture or scope change |
| [ARCHITECTURE_AND_MODELS_SPEC.md](ARCHITECTURE_AND_MODELS_SPEC.md) | Agreed DB schema, components, tech stack & C4/ERD diagrams | Model, API, or component design updates |
| [USER_STORIES.md](USER_STORIES.md) | Confirmed Jira-ready user stories & acceptance criteria | New/refined functional requirements |
| [SPRINT_TASKS_AND_QA.md](SPRINT_TASKS_AND_QA.md) | Authoritative sprint roadmap, tasks, QA checklists & Slack workflow (`F2`) | Sprint planning, task completion, bug/QA updates |
| [JIRA_CARDS_AND_SCRUM_TRACKER.md](JIRA_CARDS_AND_SCRUM_TRACKER.md) | Live Jira `F2` card inventory, reconciliation, Scrum board & User Story tracker | Every Jira sync, sprint transition, or story completion |
| [AGENTS.md](AGENTS.md) | Multi-agent roles, file ownership & operating cadence | Adding/re-scoping agent workflows |
| [../AGENTS.md](../AGENTS.md) | Repo-root Antigravity rule (auto-loaded every session) | Architectural invariant or workflow updates |
| [../.agents/skills/jira-slack-scrum-sync/SKILL.md](../.agents/skills/jira-slack-scrum-sync/SKILL.md) | On-demand skill for Jira (`F2`) & Slack sprint/scrum sync | Jira/Slack integration updates |
| [jira-backlog.csv](jira-backlog.csv) | Authoritative Jira CSV export (Epics, Stories `US-xxx`, Tasks) aligned to `F2` | Backlog or sprint updates |
| [diagrams/README.md](diagrams/README.md) | Mermaid `.mmd` sources & exported `.svg`/`.png` diagrams | Architecture, sequence, or schema edits |
