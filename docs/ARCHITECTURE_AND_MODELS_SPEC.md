# Architecture, Database Schema, Components & C4 Diagrams

> Living technical specification reflecting all **locked** architectural decisions (`ADR-011`..`ADR-024`) and the verified Sprint 1–8 implementation (42 model classes: 5 abstract in `core`, 37 concrete tables across 12 apps, plus stateless `ai_assistant`).
> See [PRODUCTION_ENGINEERING_STANDARDS.md](PRODUCTION_ENGINEERING_STANDARDS.md) for the binding layered architecture, pagination, resilience, rollback, and Admin analytics contract (`ADR-023`).

---

## 1. Technology Stack (100% Local Laptop Deployment)

| Layer | Choice | Purpose |
|---|---|---|
| **Backend Framework** | Python 3.13 / Django 6.1.3 / Django REST Framework 3.18.3 | Modular monolith REST API (14 apps under `/api/v1/`) |
| **Frontend & Voice UI** | React 19 + Vite 6.2 + TypeScript 5.7 + Tailwind CSS 4.3 + Radix UI + Recharts + `@fontsource/inter` & `gulzar` | `React.lazy` Admin Portal (12 routes) + Blind-User-First Voter Booth (Urdu-first, 5-zone keyboard `ADR-022`, Echo-Safe STT + `Alt+B` Headphone Barge-In, Wake-Word Chatbot) |
| **AI Brain & Voice (ADR-021 / EVOT-88 / EVOT-94)** | Stateless `ai_assistant` app: Layer-1 `<5 ms` Deterministic Fast-Path + Layer-2 Curated Rules + Layer-3 `gemini-3.5-flash-lite` (`thinkingLevel: MINIMAL`) primary / Local Ollama `qwen2.5:1.5b` (`num_ctx: 4096`) failover + Strict Single-Voice Neural TTS (`ur-PK-UzmaNeural` / `en-GB-SoniaNeural` via `edge-tts`, `v3:` disk cache, 125 pre-warmed clips) + Browser STT / optional `faster-whisper` | Bilingual English + Urdu constrained intent routing (`POST /api/v1/ai/route/`), numbered voice voting, and grounded voice assistant with zero ballot transcript persistence |
| **Database** | PostgreSQL 16 (`psycopg 3.3.10`) | ACID transactions, partial unique constraints, `BEFORE UPDATE OR DELETE` immutability triggers (`ADR-024`), row locks (`SELECT FOR UPDATE`) |
| **Biometrics** | WebAuthn / FIDO2 (`webauthn 2.7.0`) | Platform-locked laptop fingerprint sensor enrollment & discoverable/targeted verification |
| **Ballot Cryptography** | `cryptography 46.0.5` (2048-bit RSA Blind Signatures + Fernet + SHA-256) | Per-constituency unlinkable one-time ballot authorization, minute-bucketed `AnonymousBallot`, SHA-256 ballot hash chain, and 4-Way Conservation Audit |
| **Async, Cache & Mail** | Redis 7 + Celery 5.6.2 + **Mailpit** | Async CSV validation/promotion, scoped DRF throttles & offline-ready local Email OTP testing (optional SMTP via `.env`) |
| **Local File Storage** | Docker Local Volume (`PRIVATE_IMPORTS_ROOT` + allowlisted `MEDIA_ROOT`) | Private retention of uploaded CSVs (path + SHA-256, `SUPER_ADMIN+` audited `/download/`) & public allowlisted `party_flags/` and `electoral_symbols/` uploads |
| **API Schema** | `drf-spectacular` + `django-filter` | OpenAPI 3 / Swagger UI (`/api/docs/`) + standardized filtering |
| **Containerization** | Docker + Docker Compose | Local stack (`db`, `redis`, `mailpit`, `api`, `celery_worker`) |
| **Quality & Testing** | `pytest`, `pytest-django`, `factory-boy`, `ruff` | Automated unit, integration, concurrency, and security tests |

---

## 2. C4 Architecture Diagrams

### 2.1 Level 1 — System Context Diagram

```mermaid
flowchart TB
    Voter["Visually Impaired Voter<br/>(Uses Laptop Fingerprint / CNIC)"]
    Admin["Administrators<br/>(Creator, Super Admin, Manager, Viewer)"]
    LaptopSensor["Laptop Fingerprint Sensor<br/>(Windows Hello / TouchID via WebAuthn)"]
    MailInbox["Local Mailpit Inbox / SMTP<br/>(Receives Admin Email OTP)"]
    CSVFiles["NADRA & ECP CSV Files<br/>(Citizens, Constituencies, Candidates, Stations)"]
    System["E-Voting System<br/>(Accessible Web UI + DRF Backend)"]

    Voter -->|"1. Guided Pre-Voting Auth & NA/PA Ballots"| System
    LaptopSensor -->|"2. FIDO2 Biometric Assertion"| Voter
    Admin -->|"3. 3-Layer Auth (Password+OTP+PIN), CSVs, Elections, Results"| System
    System -->|"4. Email OTP Delivery"| MailInbox
    MailInbox -->|"5. OTP Code"| Admin
    CSVFiles -->|"6. Staged CSV Ingestion (Retained Locally)"| Admin
```

### 2.2 Level 2 — Container Diagram

```mermaid
flowchart LR
    subgraph Client["Client Browser (Laptop / Kiosk)"]
        VoterUI["Accessible Voting Booth UI<br/>(WebAuthn + RSA Blinding + Web Speech API)"]
        AdminUI["Admin Portal UI<br/>(3-Layer Login, CSV Errors, Data Explorer, Results)"]
        WebAuthnAPI["Browser WebAuthn API<br/>(Hardware Fingerprint Sensor)"]
    end

    subgraph Backend["Docker Compose Local Network (No Cloud)"]
        DRF["Django + DRF Modular Monolith<br/>(REST API + TimedVoterSessionMiddleware)"]
        PG[("PostgreSQL 16<br/>(Authoritative State, Constraints, Audit Fields)")]
        Redis[("Redis<br/>(Cache, Challenge TTL, Celery Broker)")]
        Celery["Celery Worker<br/>(Async CSV Validation / Promotion / Email)"]
        Mailpit["Mailpit SMTP & Web UI<br/>(Local Email OTP Capture)"]
        Media[("Local Server Volume<br/>(Permanent CSV Archive & Symbol Images)")]
    end

    VoterUI <-->|"WebAuthn Challenge / Assertion"| WebAuthnAPI
    VoterUI -->|"HTTPS/HTTP REST /api/v1/"| DRF
    AdminUI -->|"HTTPS/HTTP REST /api/v1/"| DRF
    DRF -->|"ACID SQL / Row Locks"| PG
    DRF -->|"Challenges / Broker"| Redis
    DRF -->|"Save CSV Path & Symbols"| Media
    Celery -->|"Consume Tasks"| Redis
    Celery -->|"Stage / Promote CSV Rows"| PG
    Celery -->|"Read Archived CSVs"| Media
    Celery -->|"Send OTP Email"| Mailpit
    DRF -->|"Fallback Sync OTP Email"| Mailpit
```

### 2.3 Level 3 — Backend Component Diagram (Modular Monolith Apps)

```mermaid
flowchart TD
    API["DRF Views + TimedVoterSessionMiddleware"]
    Core["core<br/>(AuditTrackedModel: created_by/updated_by, Validators, Exceptions)"]
    Accounts["accounts<br/>(4 Admin Roles, Password+OTP+PIN)"]
    Voters["voters<br/>(NadraCitizen, Per-Election Voter, WebAuthn)"]
    Elections["elections<br/>(Lifecycle, Configurable Lead Time, Strict Reconciliation Gate)"]
    Geo["constituencies & polling<br/>(NA/PA, BlockMappings, SerialRanges)"]
    Candidates["candidates<br/>(Parties, Symbols + TTS Metadata, Nominations)"]
    Imports["imports<br/>(CSV Upload, Permanent Path+SHA256, Row Errors)"]
    Crypto["cryptography<br/>(RSA Blind-Sign Keys & Verifier)"]
    Voting["voting & ballots<br/>(Participation Lock, AnonymousBallot)"]
    Results["results<br/>(Tallies & Strict Reconciliation)"]
    Audit["audit<br/>(Immutable AuditEvent Log)"]
    AI["ai_assistant<br/>(Constrained Brain, Bilingual STT/TTS, Scoped Chatbot — Zero Ballot Logging)"]

    API --> Accounts
    API --> Voters
    API --> Elections
    API --> Imports
    API --> Voting
    API --> Results
    API --> AI

    Accounts --> Core
    Elections --> Core
    Geo --> Core
    Candidates --> Core
    Voters --> Core
    Imports --> Core

    Imports --> Voters
    Imports --> Geo
    Imports --> Candidates
    Voters --> Geo
    Elections --> Geo
    Elections --> Results
    Voting --> Crypto
    Voting --> Elections
    Voting --> Voters
    Results --> Voting
    Accounts --> Audit
    Elections --> Audit
    Imports --> Audit
```

---

## 3. RSA Blind-Signature Voting Sequence Diagram

```mermaid
sequenceDiagram
    autonumber
    participant UI as Voter Browser (Blind Crypto)
    participant Auth as DRF Voting Auth API
    participant Crypto as Cryptography Service
    participant DB as PostgreSQL

    Note over UI,DB: Step A — Authenticated Authorization & Blind Signing
    UI->>UI: Generate random ballot_token & blinding factor r
    UI->>UI: blinded_token = Blind(ballot_token, r, RSA_Pub)
    UI->>Auth: POST /api/v1/voting/authorizations/ (session, assembly=NA, blinded_token)
    Auth->>DB: SELECT FOR UPDATE VotingParticipation(election, voter, NA)
    Auth->>DB: Assert Election=OPEN & in window, Voter eligible, NOT consumed
    Auth->>DB: Mark VotingParticipation = CONSUMED (atomic)
    Auth->>Crypto: Sign(blinded_token, RSA_Priv_NA)
    Crypto-->>Auth: blinded_signature
    Auth-->>UI: 201 Created { blinded_signature, ballot_style }

    Note over UI,DB: Step B — Unauthenticated Anonymous Ballot Casting
    UI->>UI: signature = Unblind(blinded_signature, r, RSA_Pub)
    UI->>Auth: POST /api/v1/voting/ballots/ (NO voter session! token, signature, ballot_style, candidate_id)
    Auth->>Crypto: Verify(ballot_token, signature, RSA_Pub_NA)
    Auth->>DB: INSERT AnonymousBallot (token_hash UNIQUE, ballot_style, candidate_id)
    Note right of DB: Zero FK or link to Voter, NadraCitizen, or created_by!
    Auth-->>UI: 201 Created { receipt_hash }
```

---

## 4. Updated Entity-Relationship Model

```mermaid
erDiagram
    AdministrativeUser ||--o{ AdminOTPChallenge : receives
    AdministrativeUser ||--o{ UserSession : owns
    AdministrativeUser ||--o{ DataImport : uploads

    NadraCitizen ||--o{ BiometricCredential : "enrolled WebAuthn keys"
    NadraCitizen ||--o{ Voter : "materialized per election"
    Election ||--o{ Voter : "scoped voters"

    Election ||--o{ ElectionConstituency : includes
    Constituency ||--o{ ElectionConstituency : participates
    BlockCode ||--o{ ElectionBlockMapping : mapped_in
    Election ||--o{ ElectionBlockMapping : defines
    ElectionConstituency ||--o{ ElectionBlockMapping : "NA & PA target"

    Election ||--o{ ElectionPollingStation : configures
    PollingStation ||--o{ ElectionPollingStation : participates
    PollingStationConstituency ||--o{ PollingStationSerialRange : defines
    Voter }o--|| ElectionPollingStation : "assigned via block/serial"

    Voter ||--o{ VotingParticipation : "max 1 NA + 1 PA"
    Election ||--o{ BallotStyle : defines
    BallotStyle ||--o{ BallotStyleCandidate : lists
    ElectionCandidate ||--o{ BallotStyleCandidate : appears_on

    BallotStyle ||--o{ AnonymousBallot : "receives (NO VOTER FK)"
    ElectionCandidate ||--o{ AnonymousBallot : "selected (NO VOTER FK)"
```

### Key Model Rules & Fields Added Beyond Baseline Docs
1. **`core.AuditTrackedModel`** *(Shared Base)*:
   - `id` (UUID PK), `created_at`, `created_by` (FK to `AdministrativeUser`, nullable for system-generated rows), `updated_at`, `updated_by` (FK to `AdministrativeUser`, nullable).
   - Inherited by admin-managed models (`Election`, `Constituency`, `BlockCode`, `ElectionBlockMapping`, `Candidate`, `PoliticalParty`, `ElectoralSymbol`, `ElectionCandidate`, `PollingStation`, `PollingStationSerialRange`, `NadraCitizen`, `DataImport`, etc.).
   - **Explicitly excluded** from `AnonymousBallot` (`created_by` must never point to a voter).
2. **`accounts.AdministrativeUser`**:
   - Roles: `CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`.
   - Extra fields/tables: `otp_email`, `pin_hash`, `pin_updated_at`, `AdminOTPChallenge` (hashed OTP, `expires_at`, `attempts`, `verified_at`), 3-stage login challenge state (`PASSWORD_OK -> OTP_OK -> FULL_SESSION`).
   - Hard blocks on `delete()` for `Voter`, `NadraCitizen`, `Election`, `AnonymousBallot`.
3. **`voters.NadraCitizen`** *(NEW)*:
   - `id` (UUID), `cnic_encrypted`, `cnic_lookup_hash` (HMAC-SHA256 unique), `full_name`, `civil_status` (`ACTIVE`/`SUSPENDED`), `is_disabled` (bool), `is_deceased` (bool), `province`, `city`, `block_code`, `serial_number`, `last_import` (FK to `DataImport`), `AuditTrackedModel` fields.
4. **`voters.BiometricCredential`** *(Updated for WebAuthn)*:
   - Linked to **`NadraCitizen`** (citizen keeps fingerprint across elections).
   - `credential_id` (unique base64url, used for discoverable fingerprint-first lookup), `public_key` (COSE bytes/base64), `sign_count` (replay protection), `aaguid`, `biometric_provider` (`WEBAUTHN` / `SIMULATED`), `revoked_at`, audit tracking fields.
5. **`voters.Voter`** *(Per-Election Scope)*:
   - `id` (UUID), `election` (FK), `citizen` (FK to `NadraCitizen`), `na_constituency` (FK), `pa_constituency` (FK), `polling_assignment`, `voter_status`, `created_at`, `updated_at`.
   - **Unique constraint**: `(election, citizen)`.
6. **`voting.VoterSession`** *(Timed Middleware)*:
   - `id`, `voter` (FK), `auth_method` (`FINGERPRINT_FIRST` | `CNIC_FIRST`), `token_hash`, `issued_at`, `last_activity_at`, `expires_at`, `revoked_at`.
7. **`elections.Election` & Strict Reconciliation**:
   - PostgreSQL partial unique/exclusion constraint enforcing at most one `OPEN` election at a time.
   - Configurable `MIN_ELECTION_LEAD_HOURS` (`0` in dev/demo, `24` in prod).
   - Scheduling validation strictly blocks advancing an election if NA eligible count != sum of child PA eligible counts or if block mappings are incomplete.
8. **`candidates.ElectoralSymbol` & `ElectionCandidate` (Bilingual TTS Metadata)**:
   - Includes `tts_label`, `tts_label_ur`, `accessible_description`, `accessible_description_ur`, `confirmation_prompt`, and `confirmation_prompt_ur` for seamless English + Urdu screen-reader & headphone TTS consumption.
9. **`imports.DataImport`**:
   - Stores `stored_file_reference` (permanent local server path), `file_checksum` (SHA-256), `original_filename`, `uploaded_by`, `status`, row counts, and `ImportRowError` children.
10. **`ballots.AnonymousBallot`**:
    - `id` (UUID), `election` (FK), `ballot_style` (FK), `assembly_type` (`NA`/`PA`), `election_candidate` (FK), `token_hash` (unique SHA-256 of unblinded token), `blind_signature`, `cast_at`.
    - **Zero** FK to `Voter`, `NadraCitizen`, `VoterSession`, `VotingParticipation`, or `AdministrativeUser`.
11. **`ai_assistant` (Stateless Constrained AI Brain, Bilingual STT/TTS & Scoped Chatbot — `ADR-021`)**:
    - **Zero-PII / Zero-Persistence on Ballot Turns**: Ballot-selection voice interpretation (`POST /api/v1/ai/interpret/`) NEVER persists transcripts or links voter identity to option numbers.
    - **API Endpoints**:
      - `POST /api/v1/ai/interpret/` — Constrained Brain: receives `{ transcript, language_hint, screen_state, option_count }` -> runs Tier-1 deterministic English/Urdu rule fast-path -> falls back to Tier-2 JSON-schema-constrained LLM (`AI_BRAIN_PROVIDER=ollama | gemini`) against `ai_assistant/context/screen_policies.json` -> returns `{ action, option_number, cnic_digits, language, confidence, needs_confirmation, tts_prompt }`.
      - `POST /api/v1/ai/assistant/` — Always-On Scoped Voice Chatbot (triggered by `"hey"` / `"chatbot"` / `"madad"` or `F1`): grounded strictly in `ai_assistant/context/voting_rules.json` + safe read-only booth state; refuses partisan/out-of-scope queries.
      - `POST /api/v1/ai/stt/` — Optional server-side bilingual STT endpoint (`STT_PROVIDER=faster_whisper`, offline backup to Browser Web Speech API).
      - `POST /api/v1/ai/tts/` — Optional server-side neural TTS endpoint (`TTS_PROVIDER=piper`, enhancement to Browser Web Speech API).
      - `GET /api/v1/ai/health/` — Reports active AI provider configuration (`ollama`/`gemini`, `web_speech`/`faster_whisper`, `web_speech`/`piper`) and readiness.
12. **Tactile Standard-Keyboard & Corner-Button Navigation Contract (`ADR-022`)**:
    - Frontend implements a centralized configurable `TACTILE_KEYMAP` + global `useTactileBoothNavigation` hook + high-contrast 5-zone corner/center layout mapped to ordinary laptop keys (default: `Space`/`Enter` = Big Center Approve/Confirm, `Esc` = Top-Left Back/Cancel, `Backspace`/Top-Right = Forward/Next, `ArrowUp`/`ArrowDown`/`ArrowLeft`/`ArrowRight` at Bottom-Right = Scroll/Cycle options, `R` = Repeat TTS, `F1` = Voice Chatbot, `1`–`9` = Direct option).
    - Backend ballot, pre-voting guidance, and `ai_assistant/context/screen_policies.json` responses include structured bilingual `navigation_hints` (`[{ action, key_zone, tts_prompt_en, tts_prompt_ur }]`) so headphone TTS automatically instructs blind voters which physical corner/center button to press on every screen without needing a specialized Braille keyboard.
    - Supports 100% silent button-only voting, voice-only voting, or seamless mixed mode on every voter screen.
13. **Production-Grade DRF, Layered Architecture & Admin Analytics Contract (`ADR-023`)**:
    - Every domain app separates `models.py`, `selectors.py` (read/query/aggregation), `services.py` (atomic write orchestration), `serializers.py` (separate read/write/summary schemas), thin `views.py`, `urls.py`, `permissions.py`, `tasks.py`, and shared `core/` infrastructure (`pagination.py`, `resilience.py`, `middleware.py`, `throttling.py`, `exceptions.py`, `mixins.py`).
    - All list endpoints use `StandardResultsSetPagination` (`count`, `total_pages`, `current_page`, `page_size`, `next`, `previous`, `results`; default 25, max 100) with `DjangoFilterBackend`, `SearchFilter`, and `OrderingFilter`.
    - All Admin Portal graphs (turnout curves, NA/PA vote-share bars, reconciliation charts, import health, security/audit summaries) consume dedicated server-aggregated PostgreSQL summary endpoints (e.g., `GET /api/v1/accounts/dashboard/summary/`, `GET /api/v1/results/elections/<id>/analytics/`) rather than client-side scanning of raw tables.
14. **Sprint 8 Governance, Maker-Checker Approvals, Conservation Audit & Hardening (`ADR-024`, `EVOT-83`–`EVOT-94`)**:
    - **`governance.ChangeApprovalRequest`**: 8-type Maker-Checker 4-Eyes queue (`ELECTION_TRANSITION`, `CITIZEN_CREATE`, `CITIZEN_UPDATE`, `CITIZEN_SOFT_DELETE`, `CSV_PROMOTE`, `MASTER_CREATE`, `MASTER_UPDATE`, `MASTER_SOFT_DELETE`) enforcing `SUPER_ADMIN`-only approvals, zero self-approval, `CREATOR_SUPERUSER` exclusion, strict field allowlists, and `202 Accepted` staging for `ELECTION_MANAGER` mutations.
    - **`elections.EligibleVoterSnapshot` & 4-Way Conservation Audit**: Sealed atomically upon election opening approval; `GET /api/v1/results/elections/<id>/conservation/` verifies `EligibleVoterSnapshot >= VotingParticipation == BallotIssuance == AnonymousBallot == sum(CandidateTally)` plus SHA-256 `AnonymousBallot` hash chain (`previous_ballot_hash` -> `ballot_hash`, minute-bucketed `cast_at`) and PostgreSQL 16 `BEFORE UPDATE OR DELETE` immutability triggers before certification.
    - **`voters.BlockSerialAssignment` & Soft-Delete Governance**: Composite partial unique `(block_code, serial_number)` (where `is_deleted=False`) + `OneToOneField` to `NadraCitizen`, `SoftDeletableAuditModel` on Tier-C master models, `BiometricCredential.revoked_by`/`revocation_reason`, and mid-election sealed-block NADRA CSV freeze guard (`409 ELECTION_SEALED_BLOCK_FROZEN`).
    - **Unified AI Router & Single-Voice Neural TTS (`EVOT-88`, `EVOT-94`)**: `POST /api/v1/ai/route/` (`source: "voice_command" | "chat_drawer"`) with `gemini-3.5-flash-lite` primary (`thinkingLevel: MINIMAL`) + local Ollama `qwen2.5:1.5b` (`num_ctx: 4096`) automatic failover; `POST /api/v1/voters/auth/tts/` strict single-voice neural TTS (`ur-PK-UzmaNeural` / `en-GB-SoniaNeural`, `v3:` cache, `125` pre-warmed clips, `15s` timeout, `3` retries, `240/min` throttle, zero `speechSynthesis` fallback).
