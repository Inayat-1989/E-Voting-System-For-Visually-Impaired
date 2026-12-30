# Sprint Tasks, QA Plan & Jira/Slack Sync Guide

> Designed for direct **Jira** import (CSV/API) and **Slack** sprint notifications.
> Status values: `TO DO` | `IN PROGRESS` | `IN REVIEW` | `QA TESTING` | `DONE` | `DEFERRED`.

---

## 1. Jira & Slack Workflow Conventions

- **Jira Project Key**: `F2` (`FYP 2026`, Board: `F2 board`, Site: `umt-team-qmuvu6ri.atlassian.net`)
- **Team Mapping**: **Inayat Ullah** (`S2023065045` — Architecture & Design, All Backend/Frontend Development, All AI Voice/Brain/Chatbot, Tactile Accessibility Features & FYP Documentation — `F2-43`/`45`/`46`), **Salar Khan** (`S2023065088`), **Uzair Amin** (`S2023065101`)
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
| **Sprint 2** | `accounts` (4 roles, 3-layer Auth: Password + Email OTP + PIN, session revocation, immutability guardrails) + `ADR-023` production DRF foundation (`StandardResultsSetPagination`, `SearchFilter`, `selectors`, retry/fallback, `X-Request-ID`, dashboard analytics) | `DONE` (Ruff, OpenAPI 0 warnings & 17/17 pytest verified) |
| **Sprint 3** | `constituencies`, `elections` (lifecycle + strict NA/PA reconciliation + DB constraints), `candidates` (bilingual TTS metadata), `polling` (`PollingStationSerialRange`) | `DONE` (Migrations, Ruff, OpenAPI & 23/23 pytest on PG16 verified) |
| **Sprint 4** | `voters` (`NadraCitizen`, per-election `Voter`, WebAuthn on `NadraCitizen` + dual login, timed session middleware) | `DONE` (PG16 migrations, `py_webauthn`, dual auth, `TimedVoterSessionMiddleware`, 54/54 pytest verified) |
| **Sprint 5** | `imports` (`.csv`-only upload, permanent local path+SHA256 storage, error report UI, safe `NadraCitizen` re-upload/deceased handling + all 6 ECP setup CSVs) | `DONE` (Two-step stage/validate/promote, formula-injection guard, Celery async option, PG16 verified) |
| **Sprint 6** | `blind_crypto`, `voting`, `results` (per-constituency 2048-bit RSA blind signatures, independent NA/PA anonymous ballots, live turnout + embargoed tallies & reconciliation) + **Parallel AI Backend (`ai_assistant`: Bilingual Neural TTS, 3-Tier Constrained Brain, Scoped Chatbot)** | `DONE` (Ruff 0, OpenAPI 0 warnings, 62/62 pytest on PG16 verified) |
| **Sprint 7** | Frontend Web UI (Full Admin Portal: Elections, Constituencies, Candidates, Polling, CSV Imports + templates, Results + CSV export + funnel, Citizens/Biometrics, Accounts, Audit, Security + Blind-User-First Voter Booth with Bilingual Voice/Wake-Word Chatbot + Tactile Navigation `ADR-022` + RSA Blinding) + Sprint 7B Security/Privacy + E2E Defense Dry-Run (`EVOT-73`) | `DONE` *(64/64 pytest on PG16, `tsc -b && vite build` 0 errors, authenticated live browser E2E verified 2026-12-15)* |
| **Sprint 8** | Admin Portal Governance, Media & AI/Voice Overhaul: Themed Confirm/Cancel Modals (`EVOT-83`), Maker-Checker Approval Queue + Creator/Super-Admin Override (`EVOT-84`), Party Flag & Symbol Image/SVG Upload (`EVOT-85`), Row-Click Side Detail Inspector Drawer across all Admin tables (`EVOT-86`), Live UI CSV E2E QA (`EVOT-87`), TTS/STT/AI Brain & Chatbot Overhaul (`EVOT-88`), Drawer Error Surfacing (`EVOT-89`), `BlockSerialAssignment` (`EVOT-90`), `BoothHeader` & 10m timer (`EVOT-91`), Auto-Resume Routing (`EVOT-92`), Security/AI/UI Hardening (`EVOT-93`), TTS/STT Reliability, Navbar Nastaliq & Maker-Checker Consistency Pass (`EVOT-94`) | `DONE` *(Verified on PG16 92/92 pytest + Live Browser QA 2026-12-27)* |
| **Sprint 9+** | Deferred: Non-disabled general voter support (`US-016`) + optional enhancements | `DEFERRED` |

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
| `EVOT-20` | `US-001`, `US-002` | Implement `AdministrativeUser` (`AUTH_USER_MODEL`), 4-tier `Role`, `pin_hash`, `otp_email`, `AdminOTPChallenge`, `AdminSession` | Security Agent | `DONE` |
| `EVOT-21` | `US-001` | Build 3-step login API: Step 1 Password -> Step 2 Email OTP (Mailpit/SMTP) -> Step 3 PIN -> Issue Session (`Bearer` + HttpOnly cookie) | Security Agent | `DONE` |
| `EVOT-22` | `US-002` | Build Admin management endpoints (`CREATOR_SUPERUSER` / `SUPER_ADMIN` manage OTP email, PINs, lockouts, sessions; self-PIN change) | Security Agent | `DONE` |
| `EVOT-23` | `US-003` | Enforce non-deletable voters/citizens/elections/admins & immutable ballots/audit in ORM, DRF permissions & Django admin | Security Agent | `DONE` |
| `EVOT-24` | `US-001`..`US-003` | Write pytest security suite for 3-layer auth bypass attempts, brute-force lockouts, session revocation, RBAC matrix & immutability | QA Agent | `DONE` |

### Sprint 3 — Elections, Geography, Candidates & Polling (`EVOT-30` .. `EVOT-35`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-30` | `US-007` | Implement `Constituency`, `ElectionConstituency`, `BlockCode`, `ElectionBlockMapping` (inherits `AuditTrackedModel` & `NonDeletableModel`) | Backend Architect | `DONE` |
| `EVOT-31` | `US-007` | Implement `Election`, immutable `ElectionEvent`, state machine, freeze logic, configurable lead time & PG single-OPEN partial unique constraint | Backend Architect | `DONE` |
| `EVOT-32` | `US-006`, `US-012` | Implement `PoliticalParty`, `ElectoralSymbol` (with bilingual EN+UR TTS metadata), `Candidate`, `ElectionCandidate` | Backend Architect | `DONE` |
| `EVOT-33` | `US-006`, `US-008` | Implement `PollingStation`, `ElectionPollingStation`, `PollingStationConstituency`, `PollingStationSerialRange` (atomic non-overlapping) | Backend Architect | `DONE` |
| `EVOT-34` | `US-007` | Implement **Strict Blocking NA-vs-PA Reconciliation** gate before advancing `DRAFT -> SCHEDULED` | Backend Architect | `DONE` |
| `EVOT-35` | `US-007` | Write pytest concurrency, strict reconciliation blocking, serial range non-overlap, bilingual TTS & state-transition tests | QA Agent | `DONE` |

### Sprint 4 — NADRA Citizens, Election Voters & WebAuthn (`EVOT-40` .. `EVOT-45`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-40` | `US-005`, `US-008` | Implement `NadraCitizen` (Fernet-encrypted + HMAC-hashed CNIC lookup, `is_disabled`, `is_deceased`, block/serial, `AuditTrackedModel`, `NonDeletableModel`) | Voting & Biometrics Agent | `DONE` |
| `EVOT-41` | `US-008` | Implement election-scoped `Voter` (`unique(election, citizen)`), auto-materialization service & `VoterPollingAssignment` | Voting & Biometrics Agent | `DONE` |
| `EVOT-42` | `US-009` | Implement `BiometricCredential` (linked to permanent `NadraCitizen`) & WebAuthn registration endpoints (`py_webauthn`) | Voting & Biometrics Agent | `DONE` |
| `EVOT-43` | `US-010` | Implement Dual Voter Auth API: Fingerprint-first (discoverable) & CNIC-first + WebAuthn verification + bilingual pre-voting guidance (`ADR-022`) | Voting & Biometrics Agent | `DONE` |
| `EVOT-44` | `US-011` | Implement `VoterSession` & `TimedVoterSessionMiddleware` (idle + absolute timeout -> 401 `VOTER_SESSION_EXPIRED`) | Security Agent | `DONE` |
| `EVOT-45` | `US-008`..`US-011` | Write pytest suite: deceased citizen block, non-disabled block, multi-election voter isolation, sign_count replay block, expired session 401 & full-URL security | QA Agent | `DONE` |

### Sprint 5 — CSV Import Pipeline (`EVOT-50` .. `EVOT-54`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-50` | `US-004`, `US-006` | Implement `DataImport` (permanent local file path + SHA-256), `ImportRowError`, `ImportStagingRow` & `.csv`-only validator | Data & Imports Agent | `DONE` |
| `EVOT-51` | `US-004`, `US-005` | Implement `NADRA_CITIZENS` CSV parser, validation & idempotent upsert (preserving/updating `is_deceased` & revoking sessions) | Data & Imports Agent | `DONE` |
| `EVOT-52` | `US-006` | Implement ECP CSV importers (`CONSTITUENCIES`, `BLOCK_MAPPINGS`, `PARTIES`, `CANDIDATES`, `POLLING_STATIONS`, `SERIAL_RANGES`) | Data & Imports Agent | `DONE` |
| `EVOT-53` | `US-004`, `US-005` | Build import preview, row-error report endpoint, and atomic promotion service (Celery + sync dev fallback) | Data & Imports Agent | `DONE` |
| `EVOT-54` | `US-004`..`US-006` | Write pytest suite: bad headers, duplicate CNICs, CSV formula injection, permanent file path retention, deceased re-upload | QA Agent | `DONE` |

### Sprint 6 — Blind-Signature Crypto, Voting & Results (`EVOT-60` .. `EVOT-64`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-60` | `US-012` | Implement `blind_crypto` per-`(Election, ElectionConstituency)` 2048-bit RSA blind-signature keypair generator, blind-sign service & signature verifier | Security Agent | `DONE` |
| `EVOT-61` | `US-012` | Implement `BallotStyle`, `VotingParticipation`, `BallotIssuance`, `AnonymousBallot` (zero voter/citizen/session/admin/`created_by` FK) | Voting & Biometrics Agent | `DONE` |
| `EVOT-62` | `US-012` | Implement `GET /api/v1/voting/ballots/me/`, `POST /api/v1/voting/authorizations/` (atomic lock + blind-sign) & `POST /api/v1/voting/ballots/` (unauthenticated anonymous cast) | Voting & Biometrics Agent | `DONE` |
| `EVOT-63` | `US-013` | Implement `CandidateTally`, `ConstituencyResult`, live turnout-only `GET /api/v1/results/turnout/`, strict `409 RESULTS_EMBARGOED_WHILE_OPEN` embargo, and post-close reconciliation (`ADR-023`) | Backend Architect | `DONE` |
| `EVOT-64` | `US-012`, `US-013` | Write pytest suite: double-vote guard, invalid RSA signature, replay `token_hash`, NA/PA independence, embargo enforcement, unlinkability audit | QA Agent | `DONE` |

### Sprint 6B (Parallel AI Track — `ADR-021`) — Bilingual AI Brain, Neural TTS & Wake-Word Chatbot (`AI-1` .. `AI-5`)
| Key | Linked Story | Task Summary | Owner Role / Member | Status |
|---|---|---|---|---|
| `AI-1` | `US-015` | Create `backend/ai_assistant/` app with `context/screen_policies.json` & `context/voting_rules.json` + provider interfaces (`AI_BRAIN_PROVIDER`: `deterministic`/`ollama`/`gemini`) | AI & Voice Agent (Inayat Ullah) | `DONE` |
| `AI-2` | `US-015` | Implement `POST /api/v1/ai/interpret/` (Tier-1 `<5 ms` English+Urdu deterministic fast-path + pluggable Tier-2 Ollama/Gemini JSON-schema constrained Brain, zero ballot logging) | AI & Voice Agent (Inayat Ullah) | `DONE` |
| `AI-3` | `US-017` | Implement `POST /api/v1/ai/assistant/` always-on scoped bilingual voice chatbot (strictly grounded in `voting_rules.json`, EN+UR partisan refusal guardrails) | AI & Voice Agent (Inayat Ullah) | `DONE` |
| `AI-4` | `US-014`, `US-015` | Implement disk-cached neural Pakistani Urdu (`ur-PK-UzmaNeural`) & English (`en-GB-SoniaNeural`) TTS (`POST /api/v1/voters/auth/tts/` + `prewarm_tts_cache`) & `GET /api/v1/ai/health/` | AI & Voice Agent (Inayat Ullah) | `DONE` |
| `AI-5` | `US-014`..`US-017` | Write pytest AI safety suite: bilingual number/CNIC parsing, low-confidence clarify fallback, partisan refusal, zero DB persistence on ballot turns | QA Agent | `DONE` |

### Sprint 7 — Frontend UI, Voice/Tactile Booth & FYP Defense Dry-Run (`EVOT-70` .. `EVOT-75`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-70` | `US-001`..`US-006`, `US-013` | Build polished, full-featured Admin Portal UI (`ADR-023`): 3-layer login + session/PIN management, role-aware admin console, interactive analytics graphs & live NA/PA result charts, KPI cards, reconciliation visuals, CSV upload + `ImportRowError` table, paginated/searchable/sortable citizen/voter/election/audit explorers | Frontend Agent | `DONE` *(All Admin pages including `/admin/imports` & `/admin/results` built & verified)* |
| `EVOT-71` | `US-009`..`US-012` | Build Direct `/` Urdu-First Voter Login Booth (Pakistani Green & White palette, Zero-Silence 3-Tier Queue TTS, always-focused CNIC input, platform-locked WebAuthn) | Frontend Agent | `DONE` |
| `EVOT-72` | `US-012`, `US-014`, `US-015`, `US-018` | Build Complete Headphone & Tactile Voter Frontend Flow (`BoothLayout` -> Minimal Dashboard -> Randomized NA Ballot `Draft->Confirmed` -> Randomized PA Ballot `Draft->Confirmed` -> Final Combined NA+PA Review & RSA Blind-Sign Cast -> Anonymous 10s Auto-Logout Receipt; interruptible sequential TTS with full Name+Party+Symbol readout; top 3-step progress bar + sticky Back/Repeat/Confirm bar; strict in-memory selection state, zero `sessionStorage`) | Frontend + AI Voice Agent | `DONE` *(Built & verified with `tsc -b && vite build`)* |
| `EVOT-74` | `US-017` | Wire Always-On Wake-Word (`"hey"` / `"chatbot"` / `"madad"` + `F1`) Voice Chatbot Drawer across voter screens | Frontend + AI Voice Agent | `DONE` *(Persistent `VoiceAssistantSheet` wired across Login + Authenticated Voting Booth)* |
| `EVOT-75` | `US-018` | Build keyboard & accessible action bar navigation (`Enter`/`Space` approve, `Esc` back, `1–9` & `ArrowUp`/`ArrowDown` candidate selection, `R` repeat, `Tab` language, `F1` chatbot, `H` high-contrast, `M` mic) with live bilingual TTS narration | Frontend Agent | `DONE` *(Wired across Login + Dashboard + NA/PA Ballots + Final Review + Receipt)* |
| `EVOT-73` | ALL | Full Defense Dry-Run QA: seed CSVs -> enroll fingerprints -> cast bilingual voice AND tactile-button NA/PA votes via headphones -> verify DB anonymity & zero AI ballot logs -> verify tallies | QA Agent | `DONE` *(Automated full-lifecycle E2E `test_full_e2e_integration.py` + live authenticated Mailpit browser E2E verified 2026-12-15)* |

### Sprint 7B — Backend Security, Privacy & Randomization (`EVOT-65` .. `EVOT-67`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-65` (`F2-81`) | `US-001`, `US-002` | Add Admin JSON Access (15m) + Refresh (8h) token flow & `POST /api/v1/accounts/auth/refresh/` backed by revocable `AdminSession` + silent single-flight frontend refresh | Security / Backend Agent | `DONE` *(Verified in `test_full_e2e_integration.py` + frontend `client.ts`)* |
| `EVOT-66` (`F2-82`) | `US-010`, `US-011` | Set hard voter session timer (`VOTER_SESSION_MAX_MINUTES=5`), add anonymous per-assembly participation status (`NULL` / `DRAFT` / `CONFIRMED` / `CAST` via `PATCH /api/v1/voting/progress/` + Admin turnout funnel — zero candidate linkage), AND block voter login + `/api/v1/voting/*` with `409 BOTH_VOTES_ALREADY_CAST` + bilingual prompt once both NA & PA votes are cast | Security / Backend Agent | `DONE` *(Verified in `test_full_e2e_integration.py` + `AdminResultsPage`)* |
| `EVOT-67` (`F2-83`) | `US-012` | Add server-side per-`VoterSession` cryptographically randomized candidate ordering & sequential numbering (`1..N`) for both NA and PA ballots (ephemeral `ballot_shuffle_seed`, zero link to `AnonymousBallot`) | Voting & Crypto Agent | `DONE` *(Verified in `test_full_e2e_integration.py` + `AuthenticatedVotingBooth`)* |

### Sprint 8 — Admin Portal Governance, Maker-Checker Approvals, Media Uploads, Data Integrity, Booth UX, Hardening & AI/Voice Overhaul (`EVOT-83` .. `EVOT-94`) — `DONE (Verified 2026-12-27)`
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-83` (`F2-85`) | `US-013` | Replace all browser default `window.confirm` / `alert` popups (Suspend Election, Close Election, Mark Deceased, Revoke Session/Credential) with Unified Civic Emerald themed Radix Confirmation Dialog (`Confirm` / `Cancel`) | Frontend Agent | `DONE` *(Verified 2026-12-18)* |
| `EVOT-84` (`F2-86`) | `US-002`, `US-003`, `US-019` | Implement `ADR-024` Role Governance, Soft-Delete & Maker-Checker 4-Eyes Approval Queue (`governance` app, `SUPER_ADMIN`-only approvals with zero self-approval, `SoftDeletableAuditModel` on Tier-C master models, Approval-Triggered Election Seal + `EligibleVoterSnapshot`, SHA-256 `AnonymousBallot` hash chain + PostgreSQL 16 immutability triggers, 4-Way Conservation Audit & certification gate, Admin Approvals Queue & Conservation Audit UI) | Backend + Frontend Agent | `DONE` *(Verified on PG16 `test_governance_and_conservation.py` 2026-12-18)* |
| `EVOT-85` (`F2-87`) | `US-006`, `US-012`, `US-020` | Add Image & SVG file upload support for Political Party Flags and Electoral Symbols (`MEDIA_ROOT`, multipart API, Admin upload preview in `AdminCandidatesPage`) and custom crisp Pakistani electoral symbol SVGs on Voter Booth NA/PA ballots | Backend + Frontend Agent | `DONE` *(Verified 2026-12-18)* |
| `EVOT-86` (`F2-88`) | `US-013`, `US-020` | Add Row-Click Side Detail Inspector Drawer across ALL Admin data tables displaying complete record metadata, audit attribution, and role-appropriate actions | Frontend Agent | `DONE` *(Verified 2026-12-18)* |
| `EVOT-87` (`F2-89`) | `US-004`..`US-006`, `US-020` | Execute exhaustive live Admin UI CSV Upload, Validation, `ImportRowError` Inspector & Promotion QA across all 7 dataset types | QA + Full-Stack Agent | `DONE` *(Verified 2026-12-18)* |
| `EVOT-88` | `US-014`, `US-015`, `US-017`, `US-021` | **Complete Voice/AI Overhaul**: Strict single-voice neural TTS (`ur-PK-UzmaNeural` / `en-GB-SoniaNeural`, `v3:` cache, zero SAPI fallback), 4-Priority × 3-Persistence `TtsQueueEngine` with non-interruptible sequential CNIC digit queue + 2.5s interruptible full-CNIC digit-by-digit read-back, 2-stage narration across all 7 voter screens, `SttVoiceEngine` with default Speaker Echo-Safe mode (`Alt+B` toggles Headphone Full-Duplex Barge-In) + TTS Echo Suppression Guard + optional `/api/v1/ai/stt/`, grounded `booth_assistant_manual.md`, `POST /api/v1/ai/route/` (`voice_command` / `chat_drawer`) wired live to **`gemini-3.5-flash-lite`** primary + **local Ollama `qwen2.5:1.5b`** automatic offline failover, question-safe universal always-available command executor, single-source bilingual error catalog, and unified `Gulzar` Nastaliq font everywhere | AI & Voice Agent | `DONE` *(Verified on PG16 `test_voice_ai_subsystem.py` + Live Browser QA 2026-12-27)* |
| `EVOT-89` | `US-020` | **Admin Drawer/Modal Error Surfacing**: Render form validation & API errors prominently inside open Admin side drawers/modals | Frontend Agent | `DONE` *(Verified 2026-12-18)* |
| `EVOT-90` | `US-004`, `US-008`, `US-022` | **Per-Block Unique Serial Number Registry Model (`BlockSerialAssignment`)**: Composite unique `(block_code, serial_number)` + `citizen` FK enforced across Admin UI & NADRA CSV imports | Backend + Frontend Agent | `DONE` *(Verified on PG16 `test_sprint8_features.py` 2026-12-18)* |
| `EVOT-91` | `US-011`, `US-018`, `US-023` | **Zero-Shift Responsive Booth Header, Authentic Pakistan Flag Emblem & 10-Min Voter Session Timer**: Fixed-width zero-shift controls, 2-row responsive stacking below `xl`, tilted crescent + 5-pointed star flag emblem, and 10-minute default voter session duration | Frontend + Backend Agent | `DONE` *(Verified Live Browser QA `1280×800` & `640×800` 2026-12-18)* |
| `EVOT-92` | `US-012`, `US-018`, `US-023` | **Vote-Status-Driven Auto-Resume & Smart Step Routing**: Automatically jump returning/re-authenticated voters to their exact pending NA/PA step based on live vote status | Frontend + Backend Agent | `DONE` *(Verified 2026-12-18)* |
| `EVOT-93` | `US-004`..`US-023` | **Production-Grade Security, Ballot Secrecy, AI/TTS Latency & UI Hardening Pass (All 28 Audit Findings)**: Private CSV retention (`PRIVATE_IMPORTS_ROOT` + `SUPER_ADMIN+` audited `/download/` + public `/media/` allowlist), Maker-Checker field allowlists (`INVALID_APPROVAL_FIELDS`), execution-time citizen freeze guard, `US-019 AC #2` `MASTER_CREATE` + staged multipart artwork upload, `ADR-024` minute-bucketed `AnonymousBallot` timestamps, mid-election sealed-block NADRA CSV conservation guard (`409 ELECTION_SEALED_BLOCK_FROZEN`), partial unique soft-delete CNIC & `BlockSerialAssignment` release, `BiometricCredential` `revoked_by`/`revocation_reason`, `NamedScopeRateThrottle` on TTS/ballots, `Cache-Control: public, max-age=86400` + `X-TTS-Voice` + cache pruning, Gemini 3.5 `thinkingLevel: MINIMAL` + Ollama `num_ctx: 4096` + Layer-2 quick-prompt fast-path (`<10ms`), Layer-1 `PREV_OPTION`/options `1..25`/`انگلش`/1-digit CNIC, bilingual Urdu session/voter errors, `SPEED_DOWN` clamped `0.5x..2x`, `150%` zoom header fit, closed-election disabled CNIC guard, kiosk `resetForNextVoter()`, `<html lang/dir>` sync, sequential ballot `isBusy` race fix, Admin Portal UI fixes (`AdminVotersPage` 202 handling, `CREATOR_SUPERUSER` transition hide, `AdminImportsPage` pagination/download, `AdminResultsPage` live conservation refresh, `AdminApprovalsPage` inline modal error), `React.lazy` Admin code-splitting, and hardened production Dockerfiles | 6 Specialist Remediation Bots + QA/Browser Bots | `DONE` *(Verified 2026-12-26: 91/91 pytest + 24/24 exhaustive audit + 12/12 live browser + ruff/spectacular/vite 0 errors)* |
| `EVOT-94` | `US-010`..`US-023` | **Full-Stack Consistency, TTS/STT Reliability, Navbar Nastaliq & Maker-Checker 202 Pass**: Fixed CSS specificity cascade (`[dir="rtl"] [dir="ltr"] *` overriding `.font-urdu-text` in `<header dir="ltr">`), restored strict single-voice neural TTS (removed `window.speechSynthesis` fallback, 15s backend timeout / 3 retries / `240/min` throttle / 20s shared deduplicated frontend fetch / 125 pre-warmed clips / mute-safe `setDefaultMessage` / election-aware boot narration / Stage-2 ballot default preservation), hardened `SttVoiceEngine` (Speaker Echo-Safe default, TTS Echo Suppression Guard, removed `onspeechstart` false barge-in, watchdog `rec.start()` catch fix, idempotent `startListening`, `setProcessing(false)` restart, 150ms language-switch restart, question guard in `tryExecuteGlobalCommand`, `SWITCH_LANGUAGE` `target_language` support, unified 16s AI timeout), reconciled `MASTER_CREATE` & `202 Accepted` across all Admin pages, propagated bilingual `accessible_message_en/ur` across all frontend HTTP clients + silent refresh on CSV download, aligned `booth_assistant_manual.md`/`voting_rules.json`/`.env.example`, and removed unloaded font weights, undefined CSS tokens, and hardcoded years | Full-Stack Audit & QA | `DONE` *(Verified 2026-12-27: 92/92 pytest + ruff/spectacular/makemigrations/vite 0 errors + 125 pre-warmed TTS clips + Live Browser QA 1280×800 & 640×800)* |

### Sprint 7/8 Post-Core Frontend Polish (`F2-84`, `EVOT-76` .. `EVOT-81`) & Deferred (`EVOT-82`)
| Key | Linked Story | Task Summary | Owner Role | Status |
|---|---|---|---|---|
| `EVOT-76` | `US-014`, `US-018` | Add dedicated keyboard shortcuts (`V` mute, `[`/`]` volume, `S` speed, `L` logout) + voice parity on Voter Booth | Frontend Agent | `DONE` *(Verified live in browser 2026-12-15)* |
| `EVOT-77` | `US-014`, `US-018` | Add Screen Brightness Dimmer (`B`) accessibility control + voice parity for visually impaired & photophobic voters | Frontend Agent | `DONE` *(Verified live in browser 2026-12-15)* |
| `EVOT-78` | `US-015`, `US-017` | Debug & calibrate live Microphone / STT voice capture (`SttVoiceEngine` exponential error backoff, `audio-capture`/`network` recovery, half-duplex TTS echo guard) | AI & Voice Agent | `DONE` *(Hardened in `sttEngine.ts` 2026-12-15)* |
| `EVOT-79` | `US-001`, `US-010` | Sanitize user-facing error banners on Admin & Voter screens: never display raw error codes, `request_id` UUIDs, or technical `details` — show clean plain-language messages only | Frontend Agent | `DONE` *(Clean `ErrorBanner` & Voter banners verified 2026-12-15)* |
| `EVOT-80` | `US-009` | Make election year placeholders/headings dynamic (`new Date().getFullYear()` / active election) instead of hardcoded `2026` | Frontend Agent | `DONE` *(Verified 2026-12-15)* |
| `EVOT-81` | `US-010` | Replace temporary demo CNIC placeholder (`35202-1111111-1`) with generic format `xxxxx-xxxxxxx-x` + strict 13-digit input masking across Voter & Admin | Frontend Agent | `DONE` *(Verified 2026-12-15)* |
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
3. **API, Production Standards & Docs Check (`ADR-023`)**:
   - Strict layered separation followed (`models`, `selectors`, `services`, `serializers`, thin `views`, `urls`, `permissions`, `tasks`).
   - All list endpoints use `StandardResultsSetPagination` (`page_size` capped at 100), `filterset_fields`, `search_fields`, `ordering_fields`, and `select_related`/`prefetch_related`.
   - Multi-write flows run inside `transaction.atomic()` with `select_for_update()` where needed and `transaction.on_commit()` for external side effects; transient external I/O uses bounded retry/fallback (`core/resilience.py`).
   - Endpoint appears cleanly in `/api/docs/` (`drf-spectacular --fail-on-warn` passes with 0 warnings) and returns the standard error JSON envelope with `request_id` on all failures.
4. **Code Quality Check**:
   - `ruff check` and `pytest` pass with 0 failures.
