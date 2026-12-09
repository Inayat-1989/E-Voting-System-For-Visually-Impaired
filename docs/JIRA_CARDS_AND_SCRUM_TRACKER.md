# Jira (`F2` — FYP 2026) Card Inventory, Backlog & Scrum Tracker

> **Single-View Scrum & Jira Sync Ledger**
> - **Jira Site**: `umt-team-qmuvu6ri.atlassian.net`
> - **Project**: `FYP 2026` | **Key**: **`F2`** | **Board**: `F2 board` (ID: `2`)
> - **Last Pulled from Live Jira**: 2026-12-10
> - **Authoritative Source of Truth**: Our locked architectural decisions ([AGREED_DECISIONS.md](AGREED_DECISIONS.md), `ADR-011`–`ADR-022`) govern all sprint scope, stories, and tasks. Existing fast-paced historical Jira cards (`F2-12`–`F2-55`) are preserved for audit continuity and reconciled below alongside live synced Phase 2 cards (`F2-56`–`F2-62`).

---

## 1. Team & Ownership Directory

| Team Member | Primary Domain | Active Jira Cards | Authoritative Track |
|---|---|---|---|
| **Inayat Ullah** | Full-Stack Lead, Django/DRF Architecture, PostgreSQL, Security, WebAuthn, Blind Crypto, Frontend Core & Tactile UI (`ADR-022`) | `F2-30`–`34`, `F2-40`–`42`, `F2-44`, `F2-47`–`50`, `F2-55`, **`F2-56`–`F2-59`** | Phase 2 Sprints 1–7 Core Platform |
| **Salar Khan** | AI Voice Engine (`ADR-021`): Bilingual TTS/STT, 3-Tier Constrained AI Brain (`Ollama qwen2.5` / `Gemini`), Wake-Word Chatbot | `F2-51`, `F2-52`, `F2-53`, `F2-54`, **`F2-60`–`F2-62`** | Parallel AI Track (`backend/ai_assistant/` + Voice UI) |
| **UZAIR AMIN** | FYP Documentation (Sir Asif Subhani Template), C4/Architecture/Workflow Diagrams | `F2-43`, `F2-45`, `F2-46` | Living Docs & Final Thesis / Defense Report |

---

## 2. Live Jira Sprint Summary (Pulled from `F2 board`)

| Jira Sprint ID | Sprint Name | Jira State | Cards Count | Summary / Reconciliation |
|---|---|---|---|---|
| `5` | `F2 Sprint 1` | `closed` | 9 | Idea creation, pitching, initial docs submission (`F2-18`–`25`, `F2-28`) — **All Done** |
| `6` | `F2 Sprint 2` | `closed` | 4 | Documentation (`F2-26`, `27`, `29` Done) + orphaned `F2-51` (`To Do`, Salar — needs move to active sprint) |
| `7` | `F2 Sprint 3` | `closed` | 5 | Prototype frontend (`F2-30`–`34`) — **All Done** |
| `8` | `F2 Sprint 4` | `closed` | 5 | Prototype backend (`F2-35`–`39`) — **All Done** |
| `9` | `F2 Sprint 5` | `closed` | 3 | Connecting prototype frontend & backend (`F2-40`–`42`) — **All Done** |
| `10` | `F2 Sprint 6` | `closed` | 12 | Full project DRF redesign (`F2-44`, `47`–`50`, `55` Done) + 6 unfinished doc/AI cards rolled into Sprint 7 |
| `11` | `F2 Sprint 7` | `future` | 15 | Synced active sprint: carried-over docs (`F2-43`, `45`, `46`, `47`) + reconciled AI cards (`F2-51`–`54`, `F2-60`–`62`) + Phase 2 Sprint 2 & Tactile UI (`F2-56`–`59`). |

---

## 3. Complete Live Jira Card Audit (`F2-12` through `F2-55` — 43 Cards)

### 3.1 Active, Unfinished & Actionable Cards (Needs Sync / Update in Jira)

| Jira Key | Type | Live Status | Sprint(s) | Assignee | Summary | Reconciliation Action |
|---|---|---|---|---|---|---|
| `F2-43` | Story | `In Progress` | `F2 Sprint 7` (future) | UZAIR AMIN | Re-Creation of Document (Sir Asif Subhani template) | Keep `In Progress`; align with locked `ADR-011`–`ADR-022` docs in `docs/` |
| `F2-45` | Subtask (`F2-43`) | `In Progress` | `F2 Sprint 7` (future) | UZAIR AMIN | Re-Formatting Original Documentation | Keep `In Progress` |
| `F2-46` | Subtask (`F2-43`) | `To Do` | `F2 Sprint 7` (future) | UZAIR AMIN | Adding C4, Architecture Diagram, and Workflow Diagram | **Synced (commented)**: Updated `.mmd` diagrams in `docs/diagrams/` cover `ADR-011`–`ADR-022` |
| `F2-47` | Subtask (`F2-43`) | `Done` | `F2 Sprint 7` (future) | Inayat Ullah | Designing C4, Architecture and Workflow Diagram | Already `Done` (sources in `docs/diagrams/`) |
| `F2-51` | Story | `To Do` | `F2 Sprint 7` (future) | Salar Khan | AI models research and configuration | **Synced**: Moved from closed Sprint 2 to `F2 Sprint 7` & updated with `ADR-021` `.env` provider config |
| `F2-52` | Story | `To Do` | `F2 Sprint 7` (future) | Salar Khan | AI Model research (TTS, STT, and Brain) | **Synced**: Updated description with locked `ADR-021` stack (`Ollama qwen2.5` / `Gemini Flash`, `Web Speech` / `faster-whisper` / `Piper`, zero ballot logging) |
| `F2-53` | Subtask (`F2-52`) | `To Do` | `F2 Sprint 7` (future) | Salar Khan | Find the best AI brain model for decision making | **Synced**: Updated to `ADR-021` 3-tier constrained Brain (`Deterministic Fast-Path` + swappable `Ollama qwen2.5` / `Gemini Flash`) |
| `F2-54` | Subtask (`F2-52`) | `To Do` | `F2 Sprint 7` (future) | Salar Khan | Find the right AI model for TTS and STT | **Synced**: Updated to `ADR-021`/`ADR-022` bilingual EN+UR `Web Speech API` default + `faster-whisper` / `Piper` + tactile prompt sync |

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

*(Total audited: 8 active/actionable + 35 completed = **43 cards**, `F2-12`–`F2-55`, excluding deleted `F2-17`.)*

---

## 4. Authoritative Scrum Backlog & User Story Completion Tracker

> Based on our locked source of truth ([AGREED_DECISIONS.md](AGREED_DECISIONS.md), [USER_STORIES.md](USER_STORIES.md), [SPRINT_TASKS_AND_QA.md](SPRINT_TASKS_AND_QA.md)).
> Live `F2-xx` keys will be filled into the **Jira Key** column as soon as the proposed Jira sync batch is confirmed and pushed.

### 4.1 User Story Progress Ledger

| Story ID | Epic | User Story Summary | Target Phase / Sprint | Owner | Repo Status | Live Jira Key |
|---|---|---|---|---|---|---|
| `FOUND-1` | Foundation | Phase 2 Foundation: Docker Compose (PG16/Redis/Mailpit/API/Celery/Vite), Split Settings, `core`/`audit`/`accounts`, Ruff, Pytest, CI, Live UI | Phase 2 / Sprint 1 | Inayat Ullah | **`DONE`** *(Verified 2026-12-09)* | `F2-55` (Done) + Sync Card |
| `US-003` | `EPIC-AUTH` | Admin Immutability & Audit Tracking Guardrails (`AuditTrackedModel`, append-only `AuditEvent`, block delete Voter/Citizen/Election/Ballot) | Sprint 1 (models) + Sprint 2 (API) | Inayat Ullah | **`IN PROGRESS`** *(Base models & `AuditEvent` Done; API perms in Sprint 2)* | **`F2-58`** (`F2 Sprint 7`) |
| `US-001` | `EPIC-AUTH` | 3-Layer Admin Login (Password -> Email OTP via Mailpit/SMTP -> PIN) | Sprint 2 *(Next)* | Inayat Ullah | `TO DO` | **`F2-56`** (`F2 Sprint 7`) |
| `US-002` | `EPIC-AUTH` | 4-Tier Role-Based Admin Access & Management (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`) | Sprint 2 *(Next)* | Inayat Ullah | `TO DO` | **`F2-57`** (`F2 Sprint 7`) |
| `US-006` | `EPIC-IMPORT` | Upload ECP Electoral Setup CSVs (Constituencies, Blocks, Parties, Candidates + Bilingual TTS Metadata, Polling Stations, Serial Ranges) | Sprint 3 / Sprint 5 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-007` | `EPIC-ELECTION` | Create, Strictly Reconcile (NA vs sum(PA) blocking) & Schedule Elections (PG single-OPEN constraint) | Sprint 3 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-008` | `EPIC-ELECTION` | Election-Scoped Voter Materialization (`unique(election, citizen)`, polling assignment) | Sprint 4 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-009` | `EPIC-BIOMETRIC` | WebAuthn Fingerprint Enrollment on permanent `NadraCitizen` | Sprint 4 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-010` | `EPIC-BIOMETRIC` | Dual Voter Auth (Fingerprint-First discoverable & CNIC-First + Fingerprint) | Sprint 4 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-011` | `EPIC-BIOMETRIC` | Timed Voting Session Middleware (idle + absolute timeout -> 401) | Sprint 4 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-004` | `EPIC-IMPORT` | Upload, Validate & Permanently Retain NADRA Citizen CSV (path + SHA-256 + `ImportRowError`) | Sprint 5 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-005` | `EPIC-IMPORT` | Re-Upload Outdated NADRA CSV Safely (`is_deceased` handling without altering historical rows) | Sprint 5 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-012` | `EPIC-VOTING` | Independent NA & PA RSA Blind-Signed Ballot Issuance & Anonymous Casting (`AnonymousBallot`) | Sprint 6 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-013` | `EPIC-VOTING` | Live Tally, Participation-vs-Ballot Reconciliation & Admin Data Explorer | Sprint 6 | Inayat Ullah | `TO DO` | *Pending Jira Sync* |
| `US-014` | `EPIC-AI` | Bilingual (EN+UR) Headphone TTS & Numbered Privacy-Preserving Ballot Prompts (`Web Speech` / `Piper`) | Sprint 6B *(Parallel AI)* | Salar Khan | `TO DO` | **`F2-60`** (`F2 Sprint 7`) + `F2-54` |
| `US-015` | `EPIC-AI` | Bilingual STT (`Web Speech` / `faster-whisper`) & 3-Tier Constrained AI Brain (`Deterministic` + `Ollama qwen2.5`/`Gemini`, zero ballot logging) | Sprint 6B *(Parallel AI)* | Salar Khan | `TO DO` | **`F2-61`** (`F2 Sprint 7`) + `F2-52`/`53` |
| `US-017` | `EPIC-AI` | Always-On Scoped Wake-Word Voice Chatbot (`"hey"` / `"chatbot"` / `"madad"` + `F1`) | Sprint 6B / Sprint 7 | Salar Khan + Inayat Ullah | `TO DO` | **`F2-62`** (`F2 Sprint 7`) |
| `US-018` | `EPIC-AI` | Tactile Standard-Keyboard & 5-Zone Corner/Center Button Navigation (`ADR-022`, configurable `TACTILE_KEYMAP`, no specialized Braille keypad) | Sprint 7 *(Accessibility)* | Inayat Ullah | `TO DO` | **`F2-59`** (`F2 Sprint 7`) |
| `UI-1` | Frontend & Demo | Admin Portal UI + Headphone Accessible Voting Booth + E2E FYP Defense Dry-Run | Sprint 7 | Inayat Ullah + Salar Khan | `TO DO` | *Pending Jira Sync* |
| `US-016` | `EPIC-DEFERRED` | Non-Disabled General Voter Support (`is_disabled = False`) | Post-MVP (`Deferred`) | Unassigned | `DEFERRED` | *Backlog / Deferred* |

---

## 5. Scrum Cadence & Definition of Done (DoD)

### Active Scrum Progress Snapshot
- **Completed Sprints**: Sprint 0 (Architecture & ADRs `ADR-011`–`ADR-022`) + **Sprint 1 (Phase 2 Foundation)** — **100% Verified** (`makemigrations`, `ruff check` 0 errors, `pytest` 7/7 on SQLite & PostgreSQL 16, `tsc -b && vite build` passed, 6-service Docker Compose stack live).
- **Current / Next Active Sprint (`F2 Sprint 7` in Jira -> Phase 2 Sprint 2 + Parallel AI Setup + Tactile Spec)**:
  - **Inayat Ullah**: `F2-56` (`US-001` 3-Layer Admin Auth), `F2-57` (`US-002` 4-Tier RBAC Admin Management), `F2-58` (`US-003` API Immutability Enforcement), `F2-59` (`US-018` Tactile Corner/Standard-Keyboard Navigation `ADR-022`).
  - **Salar Khan**: `F2-51`/`52`/`53`/`54` + `F2-60` (`US-014` Bilingual TTS), `F2-61` (`US-015` STT + 3-Tier Constrained Brain), `F2-62` (`US-017` Wake-Word Chatbot).
  - **UZAIR AMIN**: `F2-43`/`45`/`46` (Document re-formatting + embedding updated C4/ERD/Sequence diagrams from `docs/diagrams/`).

### Definition of Done (Mandatory Before Moving Any Card to `Done`)
1. Code passes `ruff check .` (0 warnings/errors) and `pytest` against PostgreSQL 16.
2. Frontend passes `npm run build` (`tsc -b && vite build`) with 0 TypeScript errors.
3. Zero violations of `ADR-012` (Ballot Anonymity), `ADR-021` (Zero AI ballot transcript logging / no partisan replies), or `ADR-022` (Tactile standard-keyboard & corner-button operability).
4. Living docs (`PROJECT_MASTER_CONTEXT.md`, `SPRINT_TASKS_AND_QA.md`, `JIRA_CARDS_AND_SCRUM_TRACKER.md`, `jira-backlog.csv`) updated and mirrored to `workspace/docs/`.
5. Jira `F2` card transitioned and summary posted to `#evot-standup` / `#evot-jira-feed`.
