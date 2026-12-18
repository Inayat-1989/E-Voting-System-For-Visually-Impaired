# Jira (`F2` — FYP 2026) Card Inventory, Backlog & Scrum Tracker

> **Single-View Scrum & Jira Sync Ledger**
> - **Jira Site**: `umt-team-qmuvu6ri.atlassian.net`
> - **Project**: `FYP 2026` | **Key**: **`F2`** | **Board**: `F2 board` (ID: `2`)
> - **Last Synced with Live Jira**: 2026-12-18
> - **Authoritative Source of Truth**: Our locked architectural decisions ([AGREED_DECISIONS.md](AGREED_DECISIONS.md), `ADR-011`–`ADR-024`) govern all sprint scope, stories, and tasks. Existing fast-paced historical Jira cards (`F2-12`–`F2-55`) are preserved for audit continuity and reconciled below alongside live Phase 2 stories (`F2-63`–`F2-89`).

---

## 1. Team & Ownership Directory

| Team Member | Primary Domain | Active Jira Cards | Authoritative Track |
|---|---|---|---|
| **Inayat Ullah** | **Sole Lead for Architecture & Design, All Development (Backend + Frontend), PostgreSQL, Security, WebAuthn, Blind Crypto, All AI Features (`ADR-021`: TTS/STT/Constrained Brain/Chatbot), Tactile Navigation (`ADR-022`), & GitHub Releases** | `F2-47`, `F2-51`–`55`, **`F2-63`–`F2-89`** | Phase 2 Sprints 1–8 Core Platform + Full AI & Accessibility Track |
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
| `EVOT-88` | `EPIC-AI` | Single-voice neural TTS (`ur-PK-UzmaNeural`/`en-GB-SoniaNeural`, `v3:` cache), 4-Priority × 3-Persistence queue with non-interruptible sequential CNIC digits + 2.5s interruptible full-CNIC read-back, 2-stage narration across all 7 screens, Headphone Full-Duplex Barge-In STT, live `gemini-3.5-flash-lite` + local Ollama `qwen2.5:1.5b` failover, universal always-available command executor, bilingual error catalog, and unified Gulzar Nastaliq font | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 & Live Browser QA 2026-12-18)* | *Synced* |
| `EVOT-89` | Admin UX | Surface Admin Drawer/Modal form & API errors directly inside the open drawer/modal | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | *Synced* |
| `EVOT-90` | `EPIC-IMPORT` | Dedicated `BlockSerialAssignment` Registry Model with composite unique `(block_code, serial_number)` + `citizen` FK across UI & NADRA CSV | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified on PG16 2026-12-18)* | *Synced* |
| `EVOT-91` | Booth UX | Zero-shift responsive `BoothHeader` + authentic Pakistan Flag emblem + 10-minute default Voter Session Timer | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified Live Browser QA 2026-12-18)* | *Synced* |
| `EVOT-92` | `EPIC-VOTING` | Vote-Status-Driven Auto-Resume & Smart Step Routing based on live NA/PA vote status | Sprint 8 | Inayat Ullah | **`DONE`** *(Verified 2026-12-18)* | *Synced* |
| `US-016` | `EPIC-DEFERRED` | Non-Disabled General Voter Support (`is_disabled = False`) | Post-MVP (`Deferred`) | Inayat Ullah | `DEFERRED` | *Deferred Backlog* |

---

## 5. Scrum Cadence & Definition of Done (DoD)

### Active Scrum Progress Snapshot
- **Completed Sprints**: Sprint 0 through **Sprint 7 & Sprint 7B (`F2-51`–`55`, `F2-63`–`84`)** — Full Backend (11 domain apps, 3-layer Admin auth + 15m/8h token rotation, 4-tier RBAC, strict NA/PA reconciliation, WebAuthn biometrics, 7 CSV importers, 2048-bit RSA blind signatures, per-session randomized candidate ordering, anonymous `NULL/DRAFT/CONFIRMED/CAST` progress funnel, `409 BOTH_VOTES_ALREADY_CAST`, live turnout & embargoed tallies, bilingual AI Brain/Chatbot/Neural TTS) + Complete Frontend (100% Blind-User-First Voter Booth + 12-route Admin Portal with Constituencies, Candidates, Polling, CSV Templates, Results CSV Export & Funnel) + Full-Lifecycle E2E Suite (`test_full_e2e_integration.py`) — **100% Verified on 2026-12-15** (`ruff` 0, `makemigrations --check` 0 drift, `spectacular --fail-on-warn` 0 warnings, `pytest` **64/64** on PG16, `tsc -b && vite build` 0 errors, authenticated Mailpit live browser E2E).
- **Next Active Phase — Sprint 8 (Admin Governance, Maker-Checker Approvals, Media Uploads & UX Polish — Logged, Not Started Yet)**:
  - **Inayat Ullah**:
    - `EVOT-83`: Themed Radix Confirm/Cancel Modals (replace browser default `confirm()` on Admin Suspend/Close/Deceased/Revoke).
    - `EVOT-84`: Maker-Checker Approval Queue for `ELECTION_MANAGER` changes + `SUPER_ADMIN`/`CREATOR_SUPERUSER` full Add/Modify/Delete authority on master models (blocking `ELECTION_MANAGER` from adding/modifying/deleting Citizens/Voters).
    - `EVOT-85`: Political Party Flag & Electoral Symbol Image/SVG Upload (Backend + Admin UI + Voter Booth rendering).
    - `EVOT-86`: Row-Click Side Detail Inspector Drawer across ALL Admin tables.
    - `EVOT-87`: Live Admin UI CSV Upload, Validation, `ImportRowError` Inspector & Promotion E2E QA across all 7 dataset types.
    - `EVOT-88`: Snappy Single-Voice Self-Healing Auto-Active TTS & Mic on Every Page (zero random voice switching, never silently stopping), Accurate STT with Barge-In/Interruption, Action-First Screen-Aware Voice Routing (spoken numbers/commands like cancel/delete/remove/go-back execute directly on current screen—e.g. CNIC input or NA/PA candidate pick—instead of printing in chat), and Always-On Background AI Assistant (pre-configured rules first, else real user-provided ChatGPT/Gemini API-key LLM strictly grounded in system knowledge/context).
    - `EVOT-89`: Admin Drawer/Modal Error Surfacing (show form & API errors inside the open drawer/modal rather than behind the backdrop on the background page).
    - `EVOT-90`: Dedicated `BlockSerialAssignment` Registry Model (`(block_code, serial_number)` composite unique key + `citizen` FK) enforcing strict per-block serial number uniqueness alongside global CNIC uniqueness with fast indexed queries.
    - `EVOT-91`: Single-Row Non-Wrapping `BoothHeader` on Urdu↔English language toggle + Longer Voter Session Timer (increase default from 5m to ~10m).
    - `EVOT-92`: Vote-Status-Driven Auto-Resume & Smart Step Routing (automatically resume returning/back-navigating voters at the exact right page based on live NA/PA vote status instead of restarting from the basic start).
  - **UZAIR AMIN**: `F2-43`/`45`/`46` (Document re-formatting + embedding rendered C4/ERD/Sequence diagrams from `docs/diagrams/`).

### Definition of Done (Mandatory Before Moving Any Card to `Done`)
1. Code passes `ruff check .` (0 warnings/errors), `manage.py spectacular --fail-on-warn` (0 warnings), and `pytest` against PostgreSQL 16.
2. Frontend passes `npm run build` (`tsc -b && vite build`) with 0 TypeScript errors.
3. Zero violations of `ADR-012` (Ballot Anonymity), `ADR-021` (Zero AI ballot transcript logging / no partisan replies), `ADR-022` (100% standard-keyboard corner/center tactile operability), or `ADR-023` (Layered architecture, `StandardResultsSetPagination`, atomic commit/rollback, retry/fallback, custom exceptions + `X-Request-ID`, server-aggregated Admin analytics).
4. Living docs (`PROJECT_MASTER_CONTEXT.md`, `PRODUCTION_ENGINEERING_STANDARDS.md`, `SPRINT_TASKS_AND_QA.md`, `JIRA_CARDS_AND_SCRUM_TRACKER.md`, `jira-backlog.csv`) updated and mirrored to `workspace/docs/`.
5. Jira `F2` card transitioned and summary posted to `#evot-standup` / `#evot-jira-feed`.
