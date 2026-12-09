# Sprint Tasks, QA Plan & Jira/Slack Sync Guide

> Designed for direct **Jira** import (CSV/API) and **Slack** sprint notifications.
> Status values: `TO DO` | `IN PROGRESS` | `IN REVIEW` | `QA TESTING` | `DONE` | `DEFERRED`.

---

## 1. Jira & Slack Workflow Conventions

- **Jira Project Key**: `F2` (`FYP 2026`, Board: `F2 board`, Site: `umt-team-qmuvu6ri.atlassian.net`)
- **Team Mapping**: **Inayat Ullah** (Architecture & Design, All Backend/Frontend Development, All AI Voice/Brain/Chatbot & Tactile Accessibility Features), **UZAIR AMIN** (FYP Document Creation & Formatting — `F2-43`/`45`/`46`)
- **Issue Hierarchy**: `Epic` -> `Story (US-xxx)` -> `Task / Sub-task` / `Bug`
- **Branch Naming**: `feat/F2-xxx-short-slug`, `fix/F2-xxx-short-slug`, `docs/F2-xxx-short-slug`
- **Commit Format**: `[F2-xxx] Concise imperative summary`
- **Live Jira & Scrum Tracker**: See [JIRA_CARDS_AND_SCRUM_TRACKER.md](JIRA_CARDS_AND_SCRUM_TRACKER.md) for all live Jira `F2` card keys and sprint velocity.
- **Slack Channel Mapping (Ready to Wire)**:
  - `#evot-standup` — Daily async progress / blockers & sprint transitions.
  - `#evot-jira-feed` — Jira webhooks (issue moved to `IN REVIEW`, `QA TESTING`, `DONE`).
  - `#evot-ci-qa` — GitHub Actions pytest/ruff/security-check pass/fail alerts.
  - `#evot-architecture` — ADR updates & schema change reviews.

---

## 2. Sprint Roadmap Overview

| Sprint | Goal | Status |
|---|---|---|
| **Sprint 0** | Phase 1 `/grill-me` sign-off (`ADR-011`..`022`) + living docs + Jira (`F2`)/Slack sync | `DONE` (ADRs locked; live Jira `F2` audited & synced) |
| **Sprint 1** | Phase 2 Foundation (PostgreSQL, Docker Compose + Mailpit, split settings, DRF, pytest, Ruff, CI) + `core` (`AuditTrackedModel`), `audit`, `accounts` user, React TS starter | `DONE` (Migrations, Ruff, Pytest on PG16, Vite build & Docker stack verified) |
| **Sprint 2** | `accounts` (4 roles, 3-layer Auth: Password + Email OTP + PIN, session revocation, immutability guardrails) | `TO DO` *(Next Active Sprint)* |
| **Sprint 3** | `constituencies`, `elections` (lifecycle + strict NA/PA reconciliation + DB constraints), `candidates` (bilingual TTS metadata), `polling` (`PollingStationSerialRange`) | `TO DO` |
| **Sprint 4** | `voters` (`NadraCitizen`, per-election `Voter`, WebAuthn on `NadraCitizen` + dual login, timed session middleware) | `TO DO` |
| **Sprint 5** | `imports` (`.csv`-only upload, permanent local path+SHA256 storage, error report UI, safe `NadraCitizen` re-upload/deceased handling) | `TO DO` |
| **Sprint 6** | `cryptography`, `ballots`, `voting`, `results` (RSA blind signatures, NA/PA voting, tallies, reconciliation) + **Parallel AI Backend (`ai_assistant`: Bilingual STT/TTS, 3-Tier Constrained Brain, Scoped Chatbot)** | `TO DO` |
| **Sprint 7** | Frontend Web UI (Admin Portal + Headphone-Guided Accessible Voting Booth with Bilingual Voice/Wake-Word Chatbot + Tactile Corner/Standard-Keyboard Navigation `ADR-022` + RSA Blinding) + E2E Defense Dry-Run | `TO DO` |
| **Sprint 8+** | Deferred: Non-disabled general voter support (`US-016`) + optional enhancements | `DEFERRED` |

---

## 3. Detailed Jira Task Backlog

### Sprint 0 — Architecture & Documentation (`EVOT-1` .. `EVOT-3`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-1` | — | Complete `/grill-me` Phase 1 ADRs (`ADR-011` through `ADR-020`) | Docs & Scrum Agent | `DONE` |
| `EVOT-2` | — | Maintain living `/docs` specs, C4 diagrams, models spec, and Jira/Slack backlog | Docs & Scrum Agent | `DONE` |
| `EVOT-3` | — | Import Epics & User Stories into Jira (`F2-63`–`F2-80`) and align Slack channels | Creator / PM | `DONE` *(Jira `F2` synced; Slack ready)* |

### Sprint 1 — Foundation & Core Infrastructure (`EVOT-10` .. `EVOT-16`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-10` | — | Restructure `backend/config/settings/` into `base`, `development`, `testing`, `production` (with `MIN_ELECTION_LEAD_HOURS`) | Backend Architect | `DONE` |
| `EVOT-11` | — | Configure `compose.yaml` (PostgreSQL 16, Redis, Mailpit, Django API, Celery worker, Frontend, local volumes) & `.env.example` | Backend Architect | `DONE` |
| `EVOT-12` | — | Wire DRF, `drf-spectacular` (`/api/schema/`, `/api/docs/`), `django-filter`, standard error handler | Backend Architect | `DONE` |
| `EVOT-13` | — | Configure `pytest`, `pytest-django`, `ruff`, and GitHub Actions CI workflow | QA Agent | `DONE` |
| `EVOT-14` | `US-003` | Implement `core` base models (`UUIDTimeStampedModel`, `AuditTrackedModel` with `created_by`/`updated_by`), enums, validators, exceptions | Backend Architect | `DONE` |
| `EVOT-15` | `US-003` | Implement immutable `audit.AuditEvent` service & admin hooks + initial `accounts.AdministrativeUser` | Security Agent | `DONE` |
| `EVOT-16` | — | Scaffold `frontend/` React + Vite + TypeScript shell with API client, WebAuthn & TTS stubs | Frontend Agent | `DONE` |

### Sprint 2 — Admin Auth & 4-Tier RBAC (`EVOT-20` .. `EVOT-24`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-20` | `US-001`, `US-002` | Implement `AdministrativeUser` (`AUTH_USER_MODEL`), 4-tier `Role`, `pin_hash`, `otp_email`, `AdminOTPChallenge` | Security Agent | `TO DO` |
| `EVOT-21` | `US-001` | Build 3-step login API: Step 1 Password -> Step 2 Email OTP (Mailpit/SMTP) -> Step 3 PIN -> Issue Session | Security Agent | `TO DO` |
| `EVOT-22` | `US-002` | Build Admin management endpoints (`CREATOR_SUPERUSER` / `SUPER_ADMIN` manage OTP email, PINs, self-PIN change) | Security Agent | `TO DO` |
| `EVOT-23` | `US-003` | Enforce non-deletable voters/citizens/elections & immutable ballots in DRF permissions & Django admin | Security Agent | `TO DO` |
| `EVOT-24` | `US-001`..`US-003` | Write pytest security suite for 3-layer auth bypass attempts, brute-force lockouts, RBAC matrix | QA Agent | `TO DO` |

### Sprint 3 — Elections, Geography, Candidates & Polling (`EVOT-30` .. `EVOT-35`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-30` | `US-007` | Implement `Constituency`, `ElectionConstituency`, `BlockCode`, `ElectionBlockMapping` (inherits `AuditTrackedModel`) | Backend Architect | `TO DO` |
| `EVOT-31` | `US-007` | Implement `Election`, `ElectionEvent`, state machine, freeze logic, configurable lead time & PG single-OPEN exclusion constraint | Backend Architect | `TO DO` |
| `EVOT-32` | `US-006`, `US-012` | Implement `PoliticalParty`, `ElectoralSymbol` (with `tts_label`, `accessible_description`), `Candidate`, `ElectionCandidate` | Backend Architect | `TO DO` |
| `EVOT-33` | `US-006`, `US-008` | Implement `PollingStation`, `ElectionPollingStation`, `PollingStationConstituency`, `PollingStationSerialRange` (non-overlapping) | Backend Architect | `TO DO` |
| `EVOT-34` | `US-007` | Implement **Strict Blocking NA-vs-PA Reconciliation** gate before advancing `DRAFT -> SCHEDULED` | Backend Architect | `TO DO` |
| `EVOT-35` | `US-007` | Write pytest concurrency, strict reconciliation blocking, and state-transition tests | QA Agent | `TO DO` |

### Sprint 4 — NADRA Citizens, Election Voters & WebAuthn (`EVOT-40` .. `EVOT-45`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-40` | `US-005`, `US-008` | Implement `NadraCitizen` (encrypted/hashed CNIC lookup, `is_disabled`, `is_deceased`, block/serial, `AuditTrackedModel`) | Voting & Biometrics Agent | `TO DO` |
| `EVOT-41` | `US-008` | Implement election-scoped `Voter` (`unique(election, citizen)`), auto-materialization service & `VoterPollingAssignment` | Voting & Biometrics Agent | `TO DO` |
| `EVOT-42` | `US-009` | Implement `BiometricCredential` (linked to `NadraCitizen`) & WebAuthn registration endpoints (`py_webauthn`) | Voting & Biometrics Agent | `TO DO` |
| `EVOT-43` | `US-010` | Implement Dual Voter Auth API: Fingerprint-first (discoverable) & CNIC-first + WebAuthn verification | Voting & Biometrics Agent | `TO DO` |
| `EVOT-44` | `US-011` | Implement `VoterSession` & `TimedVoterSessionMiddleware` (idle + absolute timeout) | Security Agent | `TO DO` |
| `EVOT-45` | `US-008`..`US-011` | Write pytest suite: deceased citizen block, non-disabled block, multi-election voter isolation, expired session 401 | QA Agent | `TO DO` |

### Sprint 5 — CSV Import Pipeline (`EVOT-50` .. `EVOT-54`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-50` | `US-004`, `US-006` | Implement `DataImport` (permanent local file path + SHA-256), `ImportRowError`, `ImportStagingRow` & `.csv`-only validator | Data & Imports Agent | `TO DO` |
| `EVOT-51` | `US-004`, `US-005` | Implement `NADRA_CITIZENS` CSV parser, validation & idempotent upsert (preserving/updating `is_deceased`) | Data & Imports Agent | `TO DO` |
| `EVOT-52` | `US-006` | Implement ECP CSV importers (`CONSTITUENCIES`, `BLOCK_MAPPINGS`, `PARTIES`, `CANDIDATES`, `POLLING_STATIONS`, `SERIAL_RANGES`) | Data & Imports Agent | `TO DO` |
| `EVOT-53` | `US-004`, `US-005` | Build import preview, row-error report endpoint, and atomic promotion service (Celery + sync dev fallback) | Data & Imports Agent | `TO DO` |
| `EVOT-54` | `US-004`..`US-006` | Write pytest suite: bad headers, duplicate CNICs, CSV formula injection, permanent file path retention, deceased re-upload | QA Agent | `TO DO` |

### Sprint 6 — Blind-Signature Crypto, Voting & Results (`EVOT-60` .. `EVOT-64`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-60` | `US-012` | Implement `cryptography` RSA blind-signature keypair generator, blind-sign service & signature verifier | Security Agent | `TO DO` |
| `EVOT-61` | `US-012` | Implement `BallotStyle`, `BallotStyleCandidate`, `VotingParticipation`, `BallotIssuance`, `AnonymousBallot` (zero voter/created_by FK) | Voting & Biometrics Agent | `TO DO` |
| `EVOT-62` | `US-012` | Implement `POST /api/v1/voting/authorizations/` (atomic lock + blind-sign) & `POST /api/v1/voting/ballots/` (anonymous cast) | Voting & Biometrics Agent | `TO DO` |
| `EVOT-63` | `US-013` | Implement `CandidateTally`, `ConstituencyResult`, reconciliation service (Participation vs AnonymousBallots) | Backend Architect | `TO DO` |
| `EVOT-64` | `US-012`, `US-013` | Write pytest suite: double-vote race condition, invalid RSA signature, replay `token_hash`, NA/PA independence, unlinkability audit | QA Agent | `TO DO` |

### Sprint 6B (Parallel AI Track — `ADR-021`) — Bilingual AI Brain, STT/TTS & Wake-Word Chatbot (`AI-1` .. `AI-5`)
| Key | Linked Story | Task Summary | Owner Role / Member | Status |
|---|---|---|---|---|
| `AI-1` | `US-015` | Create `backend/ai_assistant/` app with `context/screen_policies.json` & `context/voting_rules.json` + provider interfaces (`AI_BRAIN_PROVIDER`, `STT_PROVIDER`, `TTS_PROVIDER`) | AI & Voice Agent (Inayat Ullah) | `TO DO` |
| `AI-2` | `US-015` | Implement `POST /api/v1/ai/interpret/` (Tier-1 <5 ms English+Urdu deterministic fast-path + Tier-2 Ollama `qwen2.5`/Gemini JSON-schema constrained Brain, zero ballot logging) | AI & Voice Agent (Inayat Ullah) | `TO DO` |
| `AI-3` | `US-017` | Implement `POST /api/v1/ai/assistant/` always-on scoped bilingual voice chatbot (strictly grounded in `voting_rules.json`, partisan refusal guardrails) | AI & Voice Agent (Inayat Ullah) | `TO DO` |
| `AI-4` | `US-014`, `US-015` | Implement optional local `POST /api/v1/ai/stt/` (`faster-whisper` int8) & `POST /api/v1/ai/tts/` (Piper) + `GET /api/v1/ai/health/` | AI & Voice Agent (Inayat Ullah) | `TO DO` |
| `AI-5` | `US-014`..`US-017` | Write pytest AI safety suite: bilingual number/CNIC parsing, low-confidence clarify fallback, partisan refusal, zero DB persistence on ballot turns | QA Agent | `TO DO` |

### Sprint 7 — Frontend UI, Voice/Tactile Booth & FYP Defense Dry-Run (`EVOT-70` .. `EVOT-75`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-70` | `US-001`..`US-006` | Build Admin Portal UI (3-layer login + Mailpit OTP check, dashboard, CSV upload + error table, citizen/voter/election explorer, results) | Frontend Agent | `TO DO` |
| `EVOT-71` | `US-009`..`US-012` | Build Guided Pre-Voting Screen + WebAuthn Fingerprint Scanner UI (Fingerprint-first & CNIC-first) | Frontend Agent | `TO DO` |
| `EVOT-72` | `US-012`, `US-014`, `US-015`, `US-018` | Build Headphone Accessible Voting Booth (bilingual Web Speech/Piper TTS numbered options, STT + AI Brain routing, tactile standard-keyboard & 5-zone corner/center buttons, mandatory read-back confirm, client-side RSA blinding, NA/PA ballots, timer) | Frontend + AI Voice Agent | `TO DO` |
| `EVOT-74` | `US-017` | Wire Always-On Wake-Word (`"hey"` / `"chatbot"` / `"madad"` + `F1`) Voice Chatbot Drawer across voter screens | Frontend + AI Voice Agent | `TO DO` |
| `EVOT-75` | `US-018` | Build `useTactileBoothNavigation` hook & oversized corner/center accessible button layout (`Space`/`Enter` center approve, `Esc` top-left back, `Backspace`/top-right forward, bottom-right arrow scroll, `R` repeat) with live bilingual TTS focus narration | Frontend Agent | `TO DO` |
| `EVOT-73` | ALL | Full Defense Dry-Run QA: seed CSVs -> enroll 3 fingerprints -> cast bilingual voice AND tactile-button NA/PA votes via headphones -> verify DB anonymity & zero AI ballot logs -> verify tallies | QA Agent | `TO DO` |

### Sprint 8+ — Deferred Stretch Goals (`EVOT-82`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-82` | `US-016` | Non-disabled general voter eligibility toggle | Voting & Biometrics Agent | `DEFERRED` |

---

## 4. Mandatory QA Checklists (Before Moving Any Story to `DONE`)

1. **Security & Privacy Check**:
   - Can an admin or SQL query correlate `Voter` or `NadraCitizen` to `AnonymousBallot.candidate`? -> Must be **NO**.
   - Can an admin delete a `Voter`, `NadraCitizen`, `Election`, or update an `AnonymousBallot`? -> Must return **403 / 405**.
   - Does CNIC-only login work without fingerprint? -> Must be **BLOCKED**.
   - Can a `is_deceased = True` or `is_disabled = False` citizen log in? -> Must be **BLOCKED**.
   - Does `ai_assistant` persist ballot-selection transcripts or link voter identity to option numbers? -> Must be **NO** (`ADR-012` / `ADR-021`).
   - Does the AI Chatbot refuse partisan questions (*"Who should I vote for?"*) and never invent out-of-context actions? -> Must be **YES**.
   - Can a blind voter navigate, scroll candidates with headphone TTS read-back, go back/forward, and cast NA+PA ballots using **only standard laptop corner/center buttons** (`ADR-022`) with zero specialized Braille hardware? -> Must be **YES**.
2. **Database & Reconciliation Check**:
   - Migrations apply cleanly on fresh PostgreSQL.
   - `created_by`/`updated_by` populated on admin-managed records.
   - NA vs sum(PA) mismatch strictly blocks scheduling an election.
   - Constraints tested under concurrent requests (`pytest`).
3. **API & Docs Check**:
   - Endpoint appears cleanly in `/api/docs/` (`drf-spectacular`).
   - Standard error JSON envelope returned on errors.
4. **Code Quality Check**:
   - `ruff check` and `pytest` pass with 0 failures.
