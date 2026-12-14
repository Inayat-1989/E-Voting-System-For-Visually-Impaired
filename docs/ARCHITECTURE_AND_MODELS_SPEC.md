# Architecture, Database Schema, Components & C4 Diagrams

> Living technical specification reflecting all **locked** architectural decisions (`ADR-011`..`ADR-023`) and baseline architecture.
> See [PRODUCTION_ENGINEERING_STANDARDS.md](PRODUCTION_ENGINEERING_STANDARDS.md) for the binding layered architecture, pagination, resilience, rollback, and Admin analytics contract (`ADR-023`).

---

## 1. Technology Stack (100% Local Laptop Deployment)

| Layer | Choice | Purpose |
|---|---|---|
| **Backend Framework** | Python 3.13 / Django 6.x / Django REST Framework | Modular monolith REST API (`/api/v1/`) |
| **Frontend & Voice UI** | React 19 + Vite + TypeScript + Browser Web Speech API | Admin Portal + Headphone-Guided Accessible Voting Booth + Tactile Corner/Standard-Keyboard Navigation (`ADR-022`) + Wake-Word Chatbot |
| **AI Brain & Voice (ADR-021)** | Pluggable `ai_assistant` app: Deterministic Fast-Path + Ollama (`qwen2.5:1.5b/3b`) / Gemini Flash + `faster-whisper` / Web Speech STT + Web Speech / Piper TTS | Seamless bilingual English + Urdu constrained intent routing, numbered voice voting, and scoped voice assistant (1-line `.env` provider swap) |
| **Database** | PostgreSQL 16+ (`psycopg`) | ACID transactions, exclusion/unique constraints, row locks (`SELECT FOR UPDATE`) |
| **Biometrics** | WebAuthn / FIDO2 (`py_webauthn`) | Laptop fingerprint sensor enrollment & discoverable/targeted verification |
| **Ballot Cryptography** | `cryptography` (RSA Blind Signatures + SHA-256) | Unlinkable one-time ballot authorization & anonymous verification |
| **Async, Cache & Mail** | Redis + Celery + **Mailpit** | Async CSV validation/promotion & offline-ready local Email OTP testing (optional SMTP via `.env`) |
| **Local File Storage** | Docker Local Volume / Filesystem | Permanent retention of uploaded CSVs (with path + SHA-256) & symbol images (no AWS/S3) |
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
