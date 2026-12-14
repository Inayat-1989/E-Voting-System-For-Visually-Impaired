# Jira (`F2` — FYP 2026) Card Inventory, Backlog & Scrum Tracker

> **Single-View Scrum & Jira Sync Ledger**
> - **Jira Site**: `umt-team-qmuvu6ri.atlassian.net`
> - **Project**: `FYP 2026` | **Key**: **`F2`** | **Board**: `F2 board` (ID: `2`)
> - **Last Synced with Live Jira**: 2026-12-14
> - **Authoritative Source of Truth**: Our locked architectural decisions ([AGREED_DECISIONS.md](AGREED_DECISIONS.md), `ADR-011`–`ADR-022`) govern all sprint scope, stories, and tasks. Existing fast-paced historical Jira cards (`F2-12`–`F2-55`) are preserved for audit continuity and reconciled below alongside live Phase 2 stories (`F2-63`–`F2-80`).

---

## 1. Team & Ownership Directory

| Team Member | Primary Domain | Active Jira Cards | Authoritative Track |
|---|---|---|---|
| **Inayat Ullah** | **Sole Lead for Architecture & Design, All Development (Backend + Frontend), PostgreSQL, Security, WebAuthn, Blind Crypto, All AI Features (`ADR-021`: TTS/STT/Constrained Brain/Chatbot), Tactile Navigation (`ADR-022`), & GitHub Releases** | `F2-47`, `F2-51`–`55`, **`F2-63`–`F2-84`** | Phase 2 Sprints 1–8 Core Platform + Full AI & Accessibility Track |
| **UZAIR AMIN** | FYP Document Creation & Updating (Sir Asif Subhani Template formatting & embedding rendered diagrams) | `F2-43`, `F2-45`, `F2-46` | FYP Thesis / Final Documentation Formatting |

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
| `11` | `F2 Sprint 7` | `future` *(Next Active)* | 15 | Docs formatting (`F2-43`, `45`, `46` — UZAIR AMIN; `F2-47` Done — Inayat) + Reconciled AI research (`F2-51`–`54` — Inayat) + **Phase 2 Sprint 2 Auth/RBAC (`F2-63`–`65`) + AI Voice/Brain/Chatbot (`F2-66`–`68`) + Tactile Navigation (`F2-69`) — all assigned to Inayat Ullah** |
| — | `Backlog` | `open` | 11 | Upcoming Phase 2 Sprints 3–7 stories (`F2-70`–`F2-80` — all assigned to Inayat Ullah) |

---

## 3. Complete Live Jira Card Audit (`F2-12` through `F2-80`)

### 3.1 Reconciled Pre-Existing Active Cards (`F2-43`–`F2-54`)

| Jira Key | Type | Live Status | Sprint(s) | Assignee | Summary | Sync Status |
|---|---|---|---|---|---|---|
| `F2-43` | Story | `In Progress` | `F2 Sprint 7` | UZAIR AMIN | Re-Creation of Document (Sir Asif Subhani template) | **Synced** — Comment added linking `ADR-011`–`ADR-022` docs & updated diagrams |
| `F2-45` | Subtask (`F2-43`) | `In Progress` | `F2 Sprint 7` | UZAIR AMIN | Re-Formatting Original Documentation | Kept on UZAIR AMIN (`In Progress`) |
| `F2-46` | Subtask (`F2-43`) | `To Do` | `F2 Sprint 7` | UZAIR AMIN | Adding C4, Architecture Diagram, and Workflow Diagram | Kept on UZAIR AMIN (ready to embed `docs/diagrams/`) |
| `F2-47` | Subtask (`F2-43`) | `Done` | `F2 Sprint 7` | Inayat Ullah | Designing C4, Architecture and Workflow Diagram | `Done` (Architecture & diagram design owned by Inayat Ullah) |
| `F2-51` | Story | `To Do` | `F2 Sprint 7` | **Inayat Ullah** | AI models research and configuration | **Synced** — Moved out of closed Sprint 2 into `F2 Sprint 7`, reassigned to Inayat Ullah, updated with `ADR-021`/`ADR-022` |
| `F2-52` | Story | `To Do` | `F2 Sprint 7` | **Inayat Ullah** | AI Model research (TTS, STT, and Brain) | **Synced** — Reassigned to Inayat Ullah, updated with locked `ADR-021` stack |
| `F2-53` | Subtask (`F2-52`) | `To Do` | `F2 Sprint 7` | **Inayat Ullah** | Find the best AI brain model for decision making | **Synced** — Reassigned to Inayat Ullah, updated to `ADR-021` 3-tier constrained Brain |
| `F2-54` | Subtask (`F2-52`) | `To Do` | `F2 Sprint 7` | **Inayat Ullah** | Find the right AI model for TTS and STT | **Synced** — Reassigned to Inayat Ullah, updated to `ADR-021` bilingual EN+UR TTS/STT |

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
| `US-018` | `EPIC-AI` | Tactile Standard-Keyboard & 5-Zone Corner/Center Button Navigation (No Specialized Braille Keypad — `ADR-022`) | Accessibility (`F2 Sprint 7`) | Inayat Ullah | **`IN PROGRESS`** *(Login booth shortcuts `Tab`/`Enter`/`R`/`Esc`/`H`/`+`/`-`/`M` & TactileKeybar done; NA/PA ballot 5-zone corner/center UI next)* | **`F2-69`** |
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
| `UI-1` | Frontend & Demo | Admin Portal UI + Headphone Voice/Tactile Voting Booth + E2E FYP Defense Dry-Run | Sprint 7 | Inayat Ullah | **`IN PROGRESS`** *(Unified Civic Emerald & Crisp White Design System, `Inter`+`Gulzar` offline fonts, 6px/8px geometry, direct `/` Urdu-first Voter Login Booth, Zero-Silence 3-Tier TTS w/ 0.5x–2x speed + Mute/Volume, Default-On Half-Duplex STT & Earcons, Root Text Scaling 100/125/150%, AAA High-Contrast `H`, Minimalist Admin Login/Shell/Dashboard/Pages & `/admin/design-system` live; Voter Dashboard, NA/PA Ballot UI, Admin CSV/Results views & E2E dry-run next)* | **`F2-80`** (`In Progress`) |
| `EVOT-65` | `EPIC-AUTH` | Admin JSON Access (`15m`) + Refresh (`8h`) Token Flow & `POST /api/v1/accounts/auth/refresh/` | Sprint 7B (Next) | Inayat Ullah | **`TO DO`** *(Next Immediate Milestone)* | **`F2-81`** |
| `EVOT-66` | `EPIC-BIOMETRIC` | Hard 5-Min Voter Session Timer & `409 BOTH_VOTES_ALREADY_CAST` Login/Middleware Guards | Sprint 7B (Next) | Inayat Ullah | **`TO DO`** *(Next Immediate Milestone)* | **`F2-82`** |
| `EVOT-67` | `EPIC-VOTING` | Per-`VoterSession` Cryptographically Randomized NA/PA Candidate Ordering & `1..N` Numbering | Sprint 7B (Next) | Inayat Ullah | **`TO DO`** *(Next Immediate Milestone)* | **`F2-83`** |
| `EVOT-76`–`81` | Frontend & UX | Post-Core Frontend Polish (Volume/Mute Shortcuts, Brightness, Live STT Calibration, Clean Errors, Dynamic Year, Generic CNIC Placeholder) | Sprint 8+ (Post-Core) | Inayat Ullah | **`TO DO`** *(Post-Core)* | **`F2-84`** |
| `US-016` | `EPIC-DEFERRED` | Non-Disabled General Voter Support (`is_disabled = False`) | Post-MVP (`Deferred`) | Inayat Ullah | `DEFERRED` | *Deferred Backlog* |

---

## 5. Scrum Cadence & Definition of Done (DoD)

### Active Scrum Progress Snapshot
- **Completed Sprints**: Sprint 0 (`ADR-011`–`ADR-023`), **Sprint 1 (Foundation)**, **Sprint 2 (`F2-63`–`F2-65`)**, **Sprint 3 (`F2-71` + `F2-70` models/APIs)**, **Sprint 4 (`F2-72`–`F2-75`)**, **Sprint 5 (`F2-70` CSVs, `F2-76`–`F2-77`: `imports` two-step CSV pipeline, permanent retention, formula guard & safe deceased re-upload)**, **Sprint 6 (`F2-78`–`F2-79`: `blind_crypto` 2048-bit RSA blind signatures, `voting` independent NA/PA anonymous ballots, `results` live turnout & embargoed post-close reconciliation)**, **Sprint 6B (`F2-51`–`54`, `F2-66`–`68`: `ai_assistant` bilingual Tier-1/Tier-2 constrained AI brain, scoped zero-logging chatbot, disk-cached neural Pakistani Urdu/English TTS + Zero-Silence 3-Tier Queue TTS)**, & **Frontend Design System Overhaul (Part of `F2-69` / `F2-80`: Unified Civic Emerald & Crisp White Tailwind v4 + Radix UI + Motion + Recharts system, offline `Inter` + `Gulzar` Nastaliq fonts, 6px/8px architectural geometry, minimalist Admin Login/Shell/Dashboard/Pages, root 100%/125%/150% text scaling, AAA High-Contrast `H`, 0.5x–2x TTS speeds + Mute/Volume, Default-On Echo-Safe Half-Duplex STT & Web Audio Earcons)** — **100% Verified on 2026-12-14** (PG16 migrations applied, `ruff check .` 0 errors, `makemigrations --check --dry-run` 0 drift, `spectacular --fail-on-warn` 0 warnings, `pytest` **62/62** passing on PostgreSQL 16, `tsc -b && vite build` 0 errors).
- **Current / Next Active Work (Sprint 7B Backend Security -> Sprint 7 Ballot UI & Defense Dry-Run -> Sprint 8+ Polish)**:
  - **Inayat Ullah**:
    - `F2-51`–`54`, `F2-63`–`68`, `F2-70`–`79`: **`DONE`** in live Jira `F2` & verified on PostgreSQL 16 (2026-12-14).
    - `F2-69`, `F2-80`: **`IN PROGRESS`** in live Jira `F2` (Design system + Voter Login Booth + Admin Portal base complete & commented).
    - **Next Phase 1 — Sprint 7B Backend Security & Privacy**: **`F2-81`** (`EVOT-65` Admin JSON Access 15m + Refresh 8h token flow), **`F2-82`** (`EVOT-66` 5-min hard voter session timer + `409 BOTH_VOTES_ALREADY_CAST` login & middleware guards), **`F2-83`** (`EVOT-67` per-`VoterSession` cryptographically randomized NA/PA candidate ordering & `1..N` numbering).
    - **Next Phase 2 — Sprint 7 Core Voting & Admin Completion**: Voter Dashboard + NA/PA Headphone Voice/Tactile Ballot UI (`F2-69`/`F2-80`, `EVOT-72`/`74`/`75`), client-side RSA blinding, Admin CSV Upload/`ImportRowError` & Live Turnout/Post-Close Results charts (`EVOT-70`), and Full FYP Defense Dry-Run (`EVOT-73`).
    - **Next Phase 3 — Sprint 8+ Post-Core Frontend Polish**: **`F2-84`** (`EVOT-76`..`EVOT-81`: Volume/Mute keyboard shortcuts, Screen Brightness High/Low controls, Live STT mic calibration, Clean plain-language error banners, Dynamic election year, Generic `xxxxx-xxxxxxx-x` CNIC placeholder).
  - **UZAIR AMIN**: `F2-43`/`45`/`46` (Document re-formatting + embedding rendered C4/ERD/Sequence diagrams from `docs/diagrams/`).

### Definition of Done (Mandatory Before Moving Any Card to `Done`)
1. Code passes `ruff check .` (0 warnings/errors), `manage.py spectacular --fail-on-warn` (0 warnings), and `pytest` against PostgreSQL 16.
2. Frontend passes `npm run build` (`tsc -b && vite build`) with 0 TypeScript errors.
3. Zero violations of `ADR-012` (Ballot Anonymity), `ADR-021` (Zero AI ballot transcript logging / no partisan replies), `ADR-022` (100% standard-keyboard corner/center tactile operability), or `ADR-023` (Layered architecture, `StandardResultsSetPagination`, atomic commit/rollback, retry/fallback, custom exceptions + `X-Request-ID`, server-aggregated Admin analytics).
4. Living docs (`PROJECT_MASTER_CONTEXT.md`, `PRODUCTION_ENGINEERING_STANDARDS.md`, `SPRINT_TASKS_AND_QA.md`, `JIRA_CARDS_AND_SCRUM_TRACKER.md`, `jira-backlog.csv`) updated and mirrored to `workspace/docs/`.
5. Jira `F2` card transitioned and summary posted to `#evot-standup` / `#evot-jira-feed`.
