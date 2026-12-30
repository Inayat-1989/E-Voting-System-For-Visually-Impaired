# Jira (`F2` — FYP 2026) Card Inventory, Backlog & Scrum Tracker

> **Single-View Scrum & Jira Sync Ledger**
> - **Jira Site**: `umt-team-qmuvu6ri.atlassian.net`
> - **Project**: `FYP 2026` | **Key**: **`F2`** | **Board**: `F2 board` (ID: `2`)
> - **Last Synced with Live Jira**: 2026-12-31
> - **Authoritative Source of Truth**: Our locked architectural decisions ([AGREED_DECISIONS.md](AGREED_DECISIONS.md), `ADR-011`–`ADR-024`) govern all sprint scope, stories, and tasks. Existing fast-paced historical Jira cards (`F2-12`–`F2-55`) are preserved for audit continuity and reconciled below alongside live Phase 2 stories (`F2-63`–`F2-89`).

---

## 1. Team & Ownership Directory

| Team Member | Primary Domain | Active Jira Cards | Authoritative Track |
|---|---|---|---|
| **Inayat Ullah** (`S2023065045`) | **Sole Lead for Architecture & Design, All Development (Backend + Frontend), PostgreSQL, Security, WebAuthn, Blind Crypto, All AI Features (`ADR-021`: TTS/STT/Constrained Brain/Chatbot), Tactile Navigation (`ADR-022`), FYP Documentation Owner & GitHub Releases** | `F2-43`, `F2-45`–`47`, `F2-51`–`55`, **`F2-63`–`F2-89`** | Phase 2 Sprints 1–8 Core Platform, Full AI & Accessibility Track & FYP Final Documentation |
| **Salar Khan** (`S2023065088`) | Project Team Member | — | Project Support / Coordination |
| **Uzair Amin** (`S2023065101`) | Project Team Member *(previously assigned `F2-43`/`45`/`46`; reassigned to Inayat Ullah on 2026-12-18)* | — | Project Support / Coordination |

---

## 2. Live Jira Sprint Summary (Synced with `F2 board`)

| Jira Sprint ID | Sprint Name | Jira State | Cards Count | Summary / Reconciliation |
|---|---|---|---|---|
| `5` | `F2 Sprint 1` | `closed` | 9 | Idea creation, pitching, initial docs submission (`F2-18`–`25`, `F2-28`) — **All Done** |
| `6` | `F2 Sprint 2` | `closed` | 3 | Documentation (`F2-26`, `27`, `29` Done); orphaned `F2-51` moved out into `F2 Sprint 7` |
| `7` | `F2 Sprint 3` | `closed` | 5 | Prototype frontend (`F2-30`–`34`) — **All Done** |
| `8` | `F2 Sprint 4` | `closed` | 5 | Prototype backend (`F2-35`–`39`) — **All Done** |
| `9` | `F2 Sprint 5` | `closed` | 3 | Connecting prototype frontend & backend (`F2-40`–`42`) — **All Done** |
| `10` | `F2 Sprint 6` | `closed` | 12 | Full project DRF redesign (`F2-44`, `47`–`50`, `55` Done) + unfinished doc/AI cards rolled into Sprint 7 |
| `11` | `F2 Sprint 7` | `future` *(Next Active)* | 15 | Docs formatting (`F2-43`, `45`, `46` — Inayat Ullah; `F2-47` Done — Inayat) + Reconciled AI research (`F2-51`–`54` — Inayat) + **Phase 2 Sprint 2 Auth/RBAC (`F2-63`–`65`) + AI Voice/Brain/Chatbot (`F2-66`–`68`) + Tactile Navigation (`F2-69`) — all assigned to Inayat Ullah** |
| — | `Backlog` | `open` | 11 | Upcoming Phase 2 Sprints 3–7 stories (`F2-70`–`F2-80` — all assigned to Inayat Ullah) |

---

## 3. Complete Live Jira Card Audit (`F2-12` through `F2-80`)

### 3.1 Reconciled Pre-Existing Active Cards (`F2-43`–`F2-54`)

| Jira Key | Type | Live Status | Sprint(s) | Assignee | Summary | Sync Status |
|---|---|---|---|---|---|---|
| `F2-43` | Story | `In Progress` | `F2 Sprint 7` | `Uzair Amin` *(Doc owned by Inayat Ullah)* | Re-Creation of Document (Sir Asif Subhani template) | Full FYP `.docx`/`.pdf` built by Inayat Ullah; awaiting live Jira reassignment to Inayat Ullah & closure after Turnitin attachment |
| `F2-45` | Subtask (`F2-43`) | `In Progress` | `F2 Sprint 7` | `Uzair Amin` *(Doc owned by Inayat Ullah)* | Re-Formatting Original Documentation | Formatted to UMT Template v2.0 (`DOCUMENTATION_RULES.md`); awaiting live Jira reassignment & `Done` transition |
| `F2-46` | Subtask (`F2-43`) | `To Do` | `F2 Sprint 7` | `Uzair Amin` *(Doc owned by Inayat Ullah)* | Adding C4, Architecture Diagram, and Workflow Diagram | All C4, ERD, Sequence, Class & Figma diagrams embedded; awaiting live Jira reassignment & `Done` transition |
| `F2-47` | Subtask (`F2-43`) | `Done` | `F2 Sprint 7` | Inayat Ullah | Designing C4, Architecture and Workflow Diagram | `Done` (Architecture & diagram design owned by Inayat Ullah) |
| `F2-51` | Story | `Done` | `F2 Sprint 7` | **Inayat Ullah** | AI models research and configuration | `Done` on live Jira (`ADR-021`/`ADR-022` verified) |
| `F2-52` | Story | `Done` | `F2 Sprint 7` | **Inayat Ullah** | AI Model research (TTS, STT, and Brain) | `Done` on live Jira (`ADR-021` stack verified) |
| `F2-53` | Subtask (`F2-52`) | `Done` | `F2 Sprint 7` | **Inayat Ullah** | Find the best AI brain model for decision making | `Done` on live Jira (`gemini-3.5-flash-lite` + Ollama `qwen2.5:1.5b` failover) |
| `F2-54` | Subtask (`F2-52`) | `Done` | `F2 Sprint 7` | **Inayat Ullah** | Find the right AI model for TTS and STT | `Done` on live Jira (`ur-PK-UzmaNeural`/`en-GB-SoniaNeural` + Echo-Safe STT) |

### 3.2 Completed Historical Cards (`Done` — Preserved for Audit Continuity)

| Range | Count | Type(s) | Sprint(s) | Status | Milestone Covered |
|---|---|---|---|---|---|
| `F2-12`–`F2-16` | 5 | Presentation / Subtask | Backlog (pre-sprint) | `Done` | Initial Idea, Presentation & Defense Pitch 1 |
| `F2-18`–`F2-25`, `F2-28` | 9 | Idea / Presentation / Doc / Subtask | `F2 Sprint 1` (closed) | `Done` | Idea Selection, Supervisor Review, Evaluator Feedback & Doc Submission |
| `F2-26`, `F2-27`, `F2-29` | 3 | Documentation | `F2 Sprint 2` (closed) | `Done` | Initial Project Documentation & Submission |
| `F2-30`–`F2-34` | 5 | Story | `F2 Sprint 3` (closed) | `Done` | Initial Prototype Frontend & Stack Confirmation (Inayat Ullah) |
| `F2-35`–`F2-39` | 5 | Story | `F2 Sprint 4` (closed) | `Done` | Initial Prototype Django Backend, Schema & APIs |
| `F2-40`–`F2-42` | 3 | Story | `F2 Sprint 5` (closed) | `Done` | Prototype Frontend/Backend Endpoint Integration (Inayat Ullah) |
| `F2-44`, `F2-48`–`F2-50`, `F2-55` | 5 | Development / Story / Subtask | `F2 Sprint 6` (closed) | `Done` | Full DRF Architecture Redesign, Docker, Frontend/Backend Re-Modeling (Inayat Ullah) |

---

## 4. Authoritative Scrum Backlog & User Story Completion Tracker

> Based on our locked source of truth ([AGREED_DECISIONS.md](AGREED_DECISIONS.md), [USER_STORIES.md](USER_STORIES.md), [SPRINT_TASKS_AND_QA.md](SPRINT_TASKS_AND_QA.md)).
> All Phase 2 stories are live in Jira (`F2-63`–`F2-80`) and assigned to **Inayat Ullah**.

### 4.1 User Story Progress Ledger

| Story ID | Epic | User Story Summary | Target Phase / Sprint | Owner | Repo Status | Live Jira Key |
|---|---|---|---|---|---|---|
| `FOUND-1` | Foundation | Phase 2 Foundation: Docker Compose (PG16/Redis/Mailpit/API/Celery/Vite), Split Settings, `core`/`audit`/`accounts`, Ruff, Pytest, CI, Live UI | Phase 2 / Sprint 1 | Inayat Ullah | **`DONE`** *(Verified 2026-12-09)* | **`F2-55`** (`Done`) |
| `US-001` | `EPIC-AUTH` | 3-Layer Admin Login (Password -> Email OTP via Mailpit/SMTP -> PIN) | Sprint 2 (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(Verified 2026-12-10)* | **`F2-63`** |
| `US-002` | `EPIC-AUTH` | 4-Tier Role-Based Admin Access & Management (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`) | Sprint 2 (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(Verified 2026-12-10)* | **`F2-64`** |
| `US-003` | `EPIC-AUTH` | Admin Immutability & Audit Tracking Guardrails (`AuditTrackedModel`, append-only `AuditEvent`, block delete Voter/Citizen/Election/Ballot) | Sprint 1 (models) + Sprint 2 (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(ORM, DRF & Django Admin guardrails verified 2026-12-10)* | **`F2-65`** |
| `US-014` | `EPIC-AI` | Bilingual (EN+UR) Headphone TTS & Numbered Privacy-Preserving Ballot Prompts (`ur-PK-UzmaNeural`/`en-GB-SoniaNeural` disk-cached neural TTS + Zero-Silence 3-Tier Queue TTS — `ADR-021`) | Parallel AI (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(Verified 2026-12-11)* | **`F2-66`** *(+ `F2-54`)* |
| `US-015` | `EPIC-AI` | Bilingual STT & 3-Tier Constrained AI Brain Intent Router (`deterministic` Tier-1 `<5 ms` + pluggable `ollama`/`gemini`, zero ballot logging — `ADR-021`) | Parallel AI (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-67`** *(+ `F2-51`–`53`)* |
| `US-017` | `EPIC-AI` | Always-On Scoped Wake-Word Voice Chatbot (`"hey"` / `"chatbot"` / `"madad"` + `F1`, grounded in `voting_rules.json`, EN+UR partisan refusal — `ADR-021`) | Parallel AI (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(Backend verified on PG16 2026-12-11)* | **`F2-68`** |
| `US-018` | `EPIC-AI` | Tactile Standard-Keyboard & 5-Zone Corner/Center Button Navigation (No Specialized Braille Keypad — `ADR-022`) | Accessibility (`F2 Sprint 7`) | Inayat Ullah | **`DONE`** *(Full keyboard + voice + button parity verified live in browser 2026-12-15)* | **`F2-69`** |
| `US-006` | `EPIC-IMPORT` | Upload ECP Electoral Setup CSVs (Constituencies, Blocks, Parties, Candidates + Bilingual TTS Metadata, Polling Stations, Serial Ranges) | Sprint 3 + Sprint 5 | Inayat Ullah | **`DONE`** *(All 6 ECP CSV importers & models verified on PG16 2026-12-11)* | **`F2-70`** |
| `US-007` | `EPIC-ELECTION` | Create, Strictly Reconcile (NA vs sum(PA) blocking) & Schedule Elections (PG single-OPEN constraint) | Sprint 3 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-71`** |
| `US-008` | `EPIC-ELECTION` | Election-Scoped Voter Materialization (`unique(election, citizen)`, polling assignment) | Sprint 4 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-72`** |
| `US-009` | `EPIC-BIOMETRIC` | WebAuthn Fingerprint Enrollment on permanent `NadraCitizen` (`ADR-011`) | Sprint 4 | Inayat Ullah | **`DONE`** *(Platform-locked WebAuthn verified 2026-12-11)* | **`F2-73`** |
| `US-010` | `EPIC-BIOMETRIC` | Dual Voter Auth (Fingerprint-First discoverable & CNIC-First + Fingerprint) | Sprint 4 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-74`** |
| `US-011` | `EPIC-BIOMETRIC` | Timed Voting Session Middleware (idle + absolute timeout -> 401) | Sprint 4 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-75`** |
| `US-004` | `EPIC-IMPORT` | Upload, Validate & Permanently Retain NADRA Citizen CSV (path + SHA-256 + `ImportRowError`) | Sprint 5 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-76`** |
| `US-005` | `EPIC-IMPORT` | Re-Upload Outdated NADRA CSV Safely (`is_deceased` handling + active session revocation without altering historical rows) | Sprint 5 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-77`** |
| `US-012` | `EPIC-VOTING` | Independent NA & PA RSA Blind-Signed Ballot Issuance & Anonymous Casting (`AnonymousBallot` — `ADR-012`) | Sprint 6 | Inayat Ullah | **`DONE`** *(Per-constituency 2048-bit RSA + unlinked ballot verified on PG16 2026-12-11)* | **`F2-78`** |
| `US-013` | `EPIC-VOTING` | Live Turnout Monitoring, Embargoed Post-Close Tallies & Participation-vs-Ballot Reconciliation | Sprint 6 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-11)* | **`F2-79`** |
| `UI-1` | Frontend & Demo | Complete Admin Portal UI (12 routes) + Blind-User-First Voter Booth (Login, Dashboard, NA/PA Ballots, Final Review, RSA Blind-Sign Cast, 10s Auto-Logout Receipt, AI Chat) + E2E Defense Dry-Run (`EVOT-73`) | Sprint 7 | Inayat Ullah | **`DONE`** *(Verified: 64/64 PG16 pytest, `tsc -b && vite build` 0 errors, authenticated 3-layer Mailpit E2E browser audit across all 12 Admin routes & Voter Booth 2026-12-15)* | **`F2-80`** |
| `EVOT-65` | `EPIC-AUTH` | Admin JSON Access (`15m`) + Refresh (`8h`) Token Flow & `POST /api/v1/accounts/auth/refresh/` + silent frontend rotation | Sprint 7B | Inayat Ullah | **`DONE`** *(Verified in `test_full_e2e_integration.py` & frontend `client.ts` 2026-12-15)* | **`F2-81`** |
| `EVOT-66` | `EPIC-BIOMETRIC` | Hard 5-Min Voter Session Timer, Anonymous Per-Assembly Stage Funnel (`NULL/DRAFT/CONFIRMED/CAST`) & `409 BOTH_VOTES_ALREADY_CAST` Guards | Sprint 7B | Inayat Ullah | **`DONE`** *(Verified in `test_full_e2e_integration.py` & `AdminResultsPage` 2026-12-15)* | **`F2-82`** |
| `EVOT-67` | `EPIC-VOTING` | Server-Side Per-`VoterSession` Cryptographically Randomized NA/PA Candidate Ordering & `1..N` Numbering | Sprint 7B | Inayat Ullah | **`DONE`** *(Verified in `test_full_e2e_integration.py` & `AuthenticatedVotingBooth` 2026-12-15)* | **`F2-83`** |
| `EVOT-76`–`81` | Frontend & UX | Post-Core Frontend Polish (Volume/Mute/Brightness Shortcuts, Live STT Error Backoff, Clean Errors, Dynamic Year, Generic CNIC Placeholder & Strict Validation) | Sprint 7B/8 | Inayat Ullah | **`DONE`** *(Verified live in browser 2026-12-15)* | **`F2-84`** |
| `EVOT-83` | Admin UX | Themed Radix Confirm/Cancel Modals replacing browser default `confirm()` on Admin Suspend/Close/Deceased/Revoke actions | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | **`F2-85`** |
| `EVOT-84` | `EPIC-AUTH` | `ADR-024` Maker-Checker 4-Eyes Approval Queue (`SUPER_ADMIN`-only approvals, zero self-approval), Tier-C soft-delete, Approval-Triggered Election Seal + `EligibleVoterSnapshot`, SHA-256 `AnonymousBallot` hash chain + PG16 immutability triggers, and 4-Way Conservation Audit & certification gate | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-18)* | **`F2-86`** |
| `EVOT-85` | `EPIC-IMPORT` | Political Party Flag & Electoral Symbol Image/SVG Upload (Backend multipart + Admin UI + Voter Booth rendering + custom crisp Pakistani electoral symbol SVGs) | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | **`F2-87`** |
| `EVOT-86` | Admin UX | Row-Click Side Detail Inspector Drawer across ALL Admin tables (full fields, relations, audit attribution & actions) | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | **`F2-88`** |
| `EVOT-87` | QA / Imports | Live Admin UI CSV Upload, Validation, `ImportRowError` Inspector & Promotion E2E QA across all 7 dataset types | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | **`F2-89`** |
| `EVOT-88` | `EPIC-AI` | Single-voice neural TTS (`ur-PK-UzmaNeural`/`en-GB-SoniaNeural`, `v3:` cache, zero SAPI fallback), 4-Priority × 3-Persistence queue with non-interruptible sequential CNIC digits + 2.5s interruptible full-CNIC read-back, 2-stage narration across all 7 screens, Speaker Echo-Safe default STT (`Alt+B` Headphone Full-Duplex Barge-In) + TTS Echo Guard, live `gemini-3.5-flash-lite` + local Ollama `qwen2.5:1.5b` failover, question-safe universal command executor, bilingual error catalog, and unified Gulzar Nastaliq font | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 92/92 pytest & Live Browser QA 2026-12-27)* | *Synced* |
| `EVOT-89` | Admin UX | Surface Admin Drawer/Modal form & API errors directly inside the open drawer/modal | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | *Synced* |
| `EVOT-90` | `EPIC-IMPORT` | Dedicated `BlockSerialAssignment` Registry Model with composite unique `(block_code, serial_number)` + `citizen` FK across UI & NADRA CSV | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-18)* | *Synced* |
| `EVOT-91` | Booth UX | Zero-shift responsive `BoothHeader` + authentic Pakistan Flag emblem + 10-minute default Voter Session Timer | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified Live Browser QA 2026-12-18)* | *Synced* |
| `EVOT-92` | `EPIC-VOTING` | Vote-Status-Driven Auto-Resume & Smart Step Routing based on live NA/PA vote status | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | *Synced* |
| `EVOT-93` | `EPIC-GOV` | Production-Grade Security, Ballot Secrecy (`PRIVATE_IMPORTS_ROOT`, minute-bucketed `AnonymousBallot`, `MASTER_CREATE` 8-type Maker-Checker, sealed-block CSV guard), AI/TTS Latency (`thinkingLevel: MINIMAL`, `num_ctx: 4096`), `React.lazy` Admin Code-Splitting & Hardened Dockerfiles (All 28 Audit Findings) | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 91/91 pytest + Live Browser QA 2026-12-26)* | *Synced* |
| `EVOT-94` | `EPIC-AI` / `EPIC-GOV` | Full-Stack Consistency, Strict Single-Voice Neural TTS (`15s` timeout, `3` retries, `240/min` throttle, `125` pre-warmed clips, zero `speechSynthesis` fallback), Speaker Echo-Safe Default STT (`Alt+B` Headphone Full-Duplex Barge-In) + TTS Echo Guard, Navbar Nastaliq Cascade Fix & Maker-Checker `202 Accepted` Reconciliation | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 92/92 pytest + Live Browser QA 2026-12-27)* | *Synced* |
| `US-016` | `EPIC-DEFERRED` | Non-Disabled General Voter Support (`is_disabled = False`) | Post-MVP (`Deferred`) | Inayat Ullah | `DEFERRED` | *Deferred Backlog* |

---

## 5. Scrum Cadence & Definition of Done (DoD)

### Active Scrum Progress Snapshot
- **All Core Sprints Completed (Sprint 0 through Sprint 8 — `F2-51`–`55`, `F2-63`–`89`, `EVOT-1`–`EVOT-94`)**:
  - **Backend**: 14 modular apps (12 concrete DB apps + `core` + stateless `ai_assistant`, 42 model classes: 5 abstract + 37 concrete), 3-layer Admin auth (`Password -> Mailpit/SMTP Email OTP -> PIN`) with `15m`/`8h` token rotation, 4-tier RBAC, `ADR-024` 8-type Maker-Checker 4-Eyes Approval Queue (`SUPER_ADMIN`-only approvals, zero self-approval, `CREATOR_SUPERUSER` excluded), `SoftDeletableAuditModel` on Tier-C master entities, Approval-Triggered Election Seal + `EligibleVoterSnapshot`, strict blocking NA-vs-PA reconciliation, `BlockSerialAssignment` partial unique `(block_code, serial_number)`, platform-locked WebAuthn biometrics on `NadraCitizen`, 7 staged CSV importers with `PRIVATE_IMPORTS_ROOT` retention + `SUPER_ADMIN+` audited `/download/`, per-constituency 2048-bit RSA blind signatures, per-session randomized NA/PA candidate ordering, SHA-256 `AnonymousBallot` hash chain + minute-bucketed timestamps + PostgreSQL 16 `BEFORE UPDATE OR DELETE` immutability triggers, 4-Way Conservation Audit & certification gate, strict single-voice neural TTS (`ur-PK-UzmaNeural` / `en-GB-SoniaNeural`, `v3:` cache, `125` pre-warmed clips, zero SAPI fallback), and `POST /api/v1/ai/route/` 3-Layer Hybrid Router (`gemini-3.5-flash-lite` primary + local Ollama `qwen2.5:1.5b` automatic offline failover).
  - **Frontend**: 100% Blind-User-First Voter Booth (direct `/` Urdu-first, `Gulzar` Nastaliq everywhere, zero-shift responsive `BoothHeader` + authentic Pakistan flag emblem, 4-Priority × 3-Persistence `TtsQueueEngine` with non-interruptible sequential CNIC digit echo + 2.5s full-CNIC read-back, Speaker Echo-Safe default STT + `Alt+B` opt-in Headphone Full-Duplex Barge-In + TTS Echo Suppression Guard, 10-minute voter session timer, vote-status-driven auto-resume, universal voice + standard-keyboard parity, 10s auto-logout receipt) + `React.lazy` code-split 12-route Admin Portal (Radix Confirm/Cancel modals, Row-Click Side Detail Inspector Drawers with inline error display, Party Flag & Electoral Symbol PNG/JPEG/SVG upload, Maker-Checker Approvals Queue, 4-Way Conservation Audit & Recharts analytics).
  - **Final Verification (2026-12-27)**: `ruff check .` (0 errors), `manage.py makemigrations --check --dry-run` (0 drift), `manage.py spectacular --fail-on-warn` (0 warnings), **`pytest` 92/92 passing across 20 active test files (24 test modules)** on live PostgreSQL 16, `tsc -b && vite build` (0 errors), 125 pre-warmed neural TTS clips, and Live Browser QA (`1280×800` & `640×800`, 0 console errors, 0 HTTP 5xx).
  - **FYP Final Documentation (`F2-43`/`45`/`46`)**: Assigned to **Inayat Ullah** (`S2023065045`); finalized `Documentation Template/E-Voting-System-Documentation.docx` and `.pdf` in strict compliance with `DOCUMENTATION_RULES.md`.
- **Deferred Post-MVP**: `US-016` (`EVOT-82`) — Non-disabled general voter eligibility toggle (`is_disabled = False`).

### Definition of Done (Mandatory Before Moving Any Card to `Done`)
1. Code passes `ruff check .` (0 warnings/errors), `manage.py spectacular --fail-on-warn` (0 warnings), and `pytest` against PostgreSQL 16.
2. Frontend passes `npm run build` (`tsc -b && vite build`) with 0 TypeScript errors.
3. Zero violations of `ADR-012` (Ballot Anonymity), `ADR-021` (Zero AI ballot transcript logging / no partisan replies), `ADR-022` (100% standard-keyboard corner/center tactile operability), or `ADR-023` (Layered architecture, `StandardResultsSetPagination`, atomic commit/rollback, retry/fallback, custom exceptions + `X-Request-ID`, server-aggregated Admin analytics).
4. Living docs (`PROJECT_MASTER_CONTEXT.md`, `PRODUCTION_ENGINEERING_STANDARDS.md`, `SPRINT_TASKS_AND_QA.md`, `JIRA_CARDS_AND_SCRUM_TRACKER.md`, `jira-backlog.csv`) updated and mirrored to `workspace/docs/`.
5. Jira `F2` card transitioned and summary posted to `#evot-standup` / `#evot-jira-feed`.
