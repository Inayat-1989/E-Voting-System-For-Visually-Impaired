# Multi-Agent Collaboration & Ownership Playbook

> Use this file to coordinate parallel or specialized agents safely without merge conflicts, duplicated logic, or architectural drift.

---

## 1. Golden Rules for All Agents

1. **Read [PROJECT_MASTER_CONTEXT.md](PROJECT_MASTER_CONTEXT.md) first** before inspecting code or creating models.
2. **Respect File Ownership**: Only edit files inside your assigned Django apps/folders (unless coordinating a shared contract in `core/`).
3. **Follow Strict Immutability, Tracking & Privacy Rules**:
   - NEVER add a FK from `AnonymousBallot` to `Voter`, `NadraCitizen`, `VoterSession`, or `AdministrativeUser`.
   - NEVER allow deletion of `Voter`, `NadraCitizen`, `Election`, or `AnonymousBallot`.
   - NEVER store raw fingerprint images or bypass fingerprint verification in voter auth.
   - ALWAYS inherit `AuditTrackedModel` (`created_by`, `created_at`, `updated_by`, `updated_at`) on admin-managed / operational entities.
   - ALWAYS enforce strict NA vs sum(PA) reconciliation blocking before scheduling an election.
4. **Keep Living Docs Updated**: When a task finishes, a model changes, or a decision evolves, update [SPRINT_TASKS_AND_QA.md](SPRINT_TASKS_AND_QA.md), [PROJECT_MASTER_CONTEXT.md](PROJECT_MASTER_CONTEXT.md), and the relevant spec immediately—**never let docs fall behind**.

---

## 2. Agent Roster & Responsibilities

### Agent 1: `Backend Architect`
- **Owned Paths**:
  - `E-Voting-System-For-Visually-Impaired/backend/config/`
  - `E-Voting-System-For-Visually-Impaired/backend/core/`
  - `E-Voting-System-For-Visually-Impaired/backend/elections/`
  - `E-Voting-System-For-Visually-Impaired/backend/constituencies/`
  - `E-Voting-System-For-Visually-Impaired/backend/candidates/`
  - `E-Voting-System-For-Visually-Impaired/backend/polling/`
  - `E-Voting-System-For-Visually-Impaired/backend/results/`
  - `E-Voting-System-For-Visually-Impaired/compose.yaml`
- **Scope**: Split Django settings (`MIN_ELECTION_LEAD_HOURS`), local Docker Compose (PostgreSQL, Redis, Mailpit, API, Celery, local volumes), `AuditTrackedModel`, election lifecycle state machine, strict NA/PA blocking reconciliation, electoral geography, candidate nominations + TTS metadata fields, polling-station serial ranges, and tally/reconciliation services.

### Agent 2: `Security & Crypto Agent`
- **Owned Paths**:
  - `E-Voting-System-For-Visually-Impaired/backend/accounts/`
  - `E-Voting-System-For-Visually-Impaired/backend/cryptography/`
  - `E-Voting-System-For-Visually-Impaired/backend/audit/`
- **Scope**: Custom `AdministrativeUser` (4 roles), 3-layer admin auth (Password -> Email OTP via Mailpit/SMTP -> PIN), admin management APIs, RBAC & immutability enforcement, `AuditEvent` logging, `TimedVoterSessionMiddleware`, and RSA blind-signature generation/verification primitives.

### Agent 3: `Voting & Biometrics Agent`
- **Owned Paths**:
  - `E-Voting-System-For-Visually-Impaired/backend/voters/`
  - `E-Voting-System-For-Visually-Impaired/backend/voting/`
  - `E-Voting-System-For-Visually-Impaired/backend/ballots/`
- **Scope**: `NadraCitizen`, per-election `Voter` materialization, `BiometricCredential` (linked to `NadraCitizen`) + WebAuthn enrollment & dual auth (Fingerprint-first / CNIC-first), `VotingParticipation` atomic lock, blind-sign issuance endpoint, and anonymous ballot casting endpoint.

### Agent 4: `Data & Imports Agent`
- **Owned Paths**:
  - `E-Voting-System-For-Visually-Impaired/backend/imports/`
  - `E-Voting-System-For-Visually-Impaired/backend/notifications/`
- **Scope**: `.csv`-only upload validation, permanent local CSV storage (path + SHA-256), staging tables, `ImportRowError` reporting, safe `NadraCitizen` re-upload/deceased updates, ECP dataset promotion, Celery tasks, and Email OTP dispatchers (Mailpit/SMTP).

### Agent 5: `Frontend & Accessibility Agent`
- **Owned Paths**:
  - `E-Voting-System-For-Visually-Impaired/frontend/`
- **Scope**: React + Vite + TypeScript UI for Admin Portal (3-layer login, CSV uploader + error inspector, citizen/voter/election tables, results dashboard) and Accessible Voting Booth (guided pre-voting screen, WebAuthn browser API, client-side RSA blinding, Browser Web Speech API TTS prompts from backend metadata, **tactile standard-keyboard & 5-zone corner/center button navigation `ADR-022`**, NA/PA ballots, session timer UX).

### Agent 6: `QA & Test Automation Agent`
- **Owned Paths**:
  - `*/tests/` and `*/tests.py` across backend & frontend, `.github/workflows/`, `pyproject.toml` (test/lint config)
- **Scope**: `pytest` unit/integration/concurrency/security suites, `ruff` checks, CI setup, and defense demo dry-run verification.

### Agent 7: `Accessibility Voice & AI Brain Agent` *(Core MVP — `ADR-021`/`ADR-022`, Owner: Inayat Ullah)*
- **Owned Paths**:
  - `E-Voting-System-For-Visually-Impaired/backend/ai_assistant/`
  - `E-Voting-System-For-Visually-Impaired/frontend/src/accessibility/` (TTS, STT, wake-word, voice controller)
- **Scope**: Bilingual English + Urdu TTS/STT providers (`web_speech` / `piper` / `faster_whisper`), 3-tier Constrained AI Brain (`POST /api/v1/ai/interpret/`, deterministic fast-path + swappable Ollama `qwen2.5` / Gemini Flash JSON-constrained routing against `screen_policies.json`), always-on wake-word scoped chatbot (`POST /api/v1/ai/assistant/`), and zero-PII ballot privacy enforcement.

### Agent 8: `Docs & Scrum Tracker Agent`
- **Owned Paths**: `docs/`, `AGENTS.md`, `.agents/skills/jira-slack-scrum-sync/`
- **Scope**: Keeping `PROJECT_MASTER_CONTEXT.md`, `AGREED_DECISIONS.md`, `USER_STORIES.md`, `SPRINT_TASKS_AND_QA.md`, `ARCHITECTURE_AND_MODELS_SPEC.md`, `AGENTS.md`, `jira-backlog.csv`, and `docs/diagrams/` synchronized with code, Jira/Slack state, and architecture decisions at all times.

---

## 3. Operating Cadence (Now vs. Jira/Slack Connected)

1. **Active Development Mode (Sprints 1–3)**:
   - Run **1 Lead Agent** to build core models, migrations, and auth cleanly without cross-repo merge conflicts across `backend/` and `frontend/`.
   - Once Sprint 3 models & migrations stabilize, optionally fan out into **2–3 focused subagents** (`Backend`, `Frontend`, `QA`) respecting the path boundaries above.
2. **Jira & Slack Connected Mode**:
   - Load `.agents/skills/jira-slack-scrum-sync/SKILL.md` to sync sprint tasks/scrums into Jira (`F2` — `FYP 2026`) and post concise channel updates to `#evot-standup`, `#evot-jira-feed`, `#evot-ci-qa`, and `#evot-architecture` (using Zapier Jira Software Cloud & Slack MCP).

---

## 4. Safe Parallel Execution Map

- **Can Run in Parallel (After Sprint 1 `core` & `accounts` base user model exist)**:
  - `Backend Architect` (`elections`, `constituencies`, `candidates`, `polling`)
  - `Security & Crypto Agent` (3-layer admin auth + RSA blind-sign service in `cryptography/`)
  - `Frontend Agent` (Admin Portal shell & Accessible UI wireframes)
- **Sequential Dependencies (Must Wait)**:
  - `Voting & Biometrics Agent` depends on `elections.Election`, `constituencies`, and `cryptography` blind-sign service.
  - `Data & Imports Agent` depends on `voters.NadraCitizen`, `constituencies`, `candidates`, and `polling` models.
  - `QA Agent` writes tests alongside each sprint and signs off before merging to `main`.
