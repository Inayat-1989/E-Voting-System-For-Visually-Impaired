# Agreed Architecture & Design Decisions Log

This document tracks every resolved, open, and deferred decision from the `/grill-me` architecture interviews and project baseline.

**Legend**: `LOCKED` (approved & binding) | `OPEN` (needs resolution) | `DEFERRED` (skip for core MVP; implement after core is stable / if time permits).

---

## 1. Core Locked Decisions

### DEC-001 (ADR-020): FYP Scope & Operational Target — `LOCKED`
- **Decision**: Target a clean, production-oriented **Final Year Project (FYP)** built for live defense demo voting on a laptop (server + client Web UI + laptop fingerprint scanner), rather than statutory national ECP/NADRA deployment.
- **Implication**: Prioritize core functional completeness, clean data modeling, real cryptography, real WebAuthn, working Admin Portal to inspect data, and reliable CSV handling. Skip statutory government certification paperwork, multi-region cloud HA, and external government APIs.

### DEC-002 (Scope): Visually Impaired / Disabled Voters Only (Initially) — `LOCKED`
- **Decision**: Initial voting system serves **disabled / visually impaired citizens only** (`NadraCitizen.is_disabled = True`).
- **Implication**: Eligibility checks enforce `is_disabled = True` and `is_deceased = False` and `civil_status = ACTIVE`. Non-disabled voter support is `DEFERRED` (`DEF-001`).

### DEC-003 (ADR-012): Ballot Anonymity Protocol — RSA Blind Signatures — `LOCKED`
- **Decision**: Use **RSA blind-signed one-time ballot tokens** implemented via the `cryptography` and `ballots`/`voting` apps.
- **Protocol Flow**:
  1. Authenticated voter requests ballot authorization for `(election, assembly_type)` (`NA` or `PA`).
  2. Server validates eligibility & locks `VotingParticipation` inside `transaction.atomic()` (marks authorization `ISSUED`, preventing a second issuance for that assembly).
  3. Client generates random `ballot_token`, blinds it with RSA public key `(n, e)`, and sends `blinded_token`.
  4. Server signs `blinded_token` with election/assembly private key and returns `blinded_signature` (server never sees `ballot_token`).
  5. Client unblinds `blinded_signature` -> `(ballot_token, signature)`.
  6. Client submits `(ballot_token, signature, ballot_style_id, candidate_id)` to an **unauthenticated** anonymous cast endpoint.
  7. Server verifies RSA signature, computes `token_hash = SHA256(ballot_token)`, enforces unique `token_hash` in `AnonymousBallot`, and saves the immutable ballot with **zero foreign key to `Voter` or `NadraCitizen`**.
- **Why**: Proves genuine mathematical unlinkability during the FYP defense without requiring complex mix-nets or homomorphic tallies.

### DEC-004 (ADR-011): Biometric Verification — WebAuthn/FIDO2 Laptop Sensor — `LOCKED`
- **Decision**: Use **WebAuthn/FIDO2** against the laptop's built-in fingerprint sensor for live verification during the FYP defense, backed by a pluggable `BiometricProvider` boundary (with controlled demo/override support only if needed for non-enrolled CSV rows).
- **Biometric Ownership (`OPEN-06` Resolved)**: `BiometricCredential` attaches to permanent **`NadraCitizen`** (not election-scoped `Voter`), so a citizen enrolls once and can scan their fingerprint across all future elections.
- **Dual Voter Login Flows**:
  1. **Fingerprint-first (Discoverable Credential)**: Voter places finger on scanner anytime on the guided pre-voting screen -> WebAuthn assertion resolves `NadraCitizen` -> validates `is_disabled=True` & `is_deceased=False` -> creates/gets election `Voter(election, citizen)` -> opens voting dashboard.
  2. **CNIC-first**: Voter enters CNIC -> system locates `NadraCitizen` -> prompts for fingerprint scan to verify -> opens voting dashboard.
- **Timed Session Middleware & Pre-Voting Guided Page**:
  - An abstracted guided pre-voting page guides visually impaired voters through fingerprint scanning before entering the ballot screen.
  - Voting sessions enforce idle and total-duration limits via backend `TimedVoterSessionMiddleware` + DB session expiry checks.

### DEC-005 (Data Model & Tracking): Separate `NadraCitizen`, Per-Election `Voter` & Full Audit Metadata — `LOCKED`
- **Decision**: Maintain two distinct tables with different responsibilities:
  - `NadraCitizen`: Civil-registry source of truth populated/updated via NADRA CSV uploads (`cnic`, `full_name`, `civil_status`, `is_disabled`, `is_deceased`, `province`, `city`, `block_code`, `serial_number`).
  - `Voter`: Election-specific voter record with unique constraint `(election, citizen)`. Created/populated from `NadraCitizen` when an election runs / citizen logs in for that election (e.g., 20 disabled citizens across 3 elections = 60 `Voter` rows).
- **Deceased & Re-Upload Rules**:
  - CSV files can be re-uploaded at any time to refresh `NadraCitizen`.
  - If an existing citizen is NOT deceased, keep/update safely; if marked deceased (`is_deceased = True`), update deceased status.
  - Deceased citizens are strictly blocked from logging in or voting.
- **Full Audit Metadata**: All admin-managed and operational entities inherit `created_at`, `created_by`, `updated_at`, and `updated_by` (plus `AuditEvent` history). `AnonymousBallot` explicitly excludes `created_by` / voter references to preserve ballot secrecy.

### DEC-006 (ADR-013): Administrative 3-Layer Authentication & 4-Tier RBAC — `LOCKED`
- **Decision**: Administrative users authenticate through **3 sequential layers**:
  1. **Password** (strong hashed password)
  2. **Email OTP** (time-limited OTP sent to admin's registered `otp_email`, viewed locally via Mailpit in Docker Compose or optional real SMTP via `.env`)
  3. **PIN Code** (hashed admin PIN, changeable inside dashboard for authorized admins)
- **4 Administrative Roles**:
  1. `CREATOR_SUPERUSER`: System creator/developer role; highest privilege; bug/issue resolution, full access including managing `SUPER_ADMIN`.
  2. `SUPER_ADMIN`: Default operational super admin; can manage other admins (update their OTP email & PIN), change own PIN in dashboard, manage elections, CSVs, and view results.
  3. `ELECTION_MANAGER`: Can create/modify elections, upload/re-upload CSVs, and view results. Cannot manage admins.
  4. `VIEWER`: Read-only access to permitted dashboards, election stats, and results.
- **Non-Negotiable Immutability & Rights Rules**:
  - **Admins CANNOT delete/remove voters** (universal voting right).
  - **Admins CANNOT delete elections** (can create and modify within lifecycle rules only).
  - **Admins CANNOT alter already cast votes**.

### DEC-007 (Data Imports & ADR-018): CSV-Only Import & Permanent Local Retention — `LOCKED`
- **Decision**: Support `.csv` uploads only (no Excel/JSON/XML needed now). Provide header validation, row-level validation, duplicate detection, clear row-level error reports in the Admin Portal, staged preview/promotion, and safe re-upload for `NadraCitizen`.
- **Permanent Local Retention**: Uploaded CSV files are **never discarded** — stored permanently on local server/volume storage with `stored_file_reference` (file path) and SHA-256 `file_checksum` on `DataImport` so every imported record can be backtracked to its exact source CSV.

### DEC-008 (ADR-017 & Stack): 100% Local Docker Compose Stack — `LOCKED`
- **Decision**: Everything runs **100% locally** on the laptop (no cloud/AWS hosting).
- **Stack**: Django + DRF modular monolith (`E-Voting-System-For-Visually-Impaired/backend/`), PostgreSQL 16 (DB-level constraints & row locks), Redis + Celery (async CSV processing & OTP dispatch; never authoritative for vote state), **Mailpit** (local SMTP inbox UI for offline Email OTP demo), local filesystem/Docker volumes for CSVs & symbol images, `drf-spectacular` OpenAPI docs, `pytest`, `ruff`.

### DEC-009 (ADR-014): Election Scheduling & Lifecycle Constraints — `LOCKED`
- **Decision**:
  - Elections can be created early and automatically open/close according to `scheduled_start_at` and `scheduled_end_at` (stored in UTC with explicit election timezone; `start < end`).
  - PostgreSQL exclusion/partial-unique constraint enforces **at most one `OPEN` election at a time**.
  - Minimum scheduling lead time (`MIN_ELECTION_LEAD_HOURS`) is configurable via environment settings (`0` in dev/FYP demo so elections can be scheduled/opened live during defense, `24` in production mode).

### DEC-010 (ADR-015): Serial-Number & Polling-Station Allocation — `LOCKED`
- **Decision**: Use configurable `PollingStationSerialRange(election, polling_station_constituency, block_code, serial_start, serial_end)` with DB/validation checks preventing overlapping ranges in the same scope, defaulting to 100-voter ranges when generating demo data.

### DEC-011 (ADR-016): Strict NA vs. PA Voter Reconciliation — `LOCKED`
- **Decision**: Every block code maps to **both** one NA constituency and one PA constituency—NA and PA eligible voter populations are strictly identical.
- **Strict Blocking Validation**: If an NA constituency's eligible voter count does not equal the sum of its child PA constituencies' eligible voter counts (or block mappings are incomplete/mismatched), the system **blocks** creating/scheduling the election into a ready state and surfaces a clear error instructing the admin to correct the underlying data first. Data is never silently overwritten.

### DEC-012 (ADR-019): Frontend Boundary & Accessibility / Bilingual TTS-STT Plan — `LOCKED`
- **Decision**: Backend remains strictly API-first (DRF `/api/v1/`).
  - Backend models/serializers (`ElectoralSymbol`, `ElectionCandidate`, API error envelopes) include structured **bilingual TTS metadata** (`tts_label`, `tts_label_ur`, `accessible_description`, `accessible_description_ur`, `confirmation_prompt`, `confirmation_prompt_ur`).
  - Full interactive **Bilingual English + Urdu TTS, STT, Constrained AI Brain, and Always-On Scoped Wake-Word Chatbot** are promoted into the **Core MVP** (see `DEC-013 / ADR-021`), rather than deferred.

### DEC-013 (ADR-021): AI Voice Engine (Bilingual TTS/STT), Constrained AI Brain & Wake-Word Chatbot — `LOCKED`
- **Decision**: Integrate a dedicated, privacy-preserving `ai_assistant` Django app + React voice controller supporting **4 tightly integrated AI capabilities** for completely blind voters using headphones:
  1. **Headphone TTS Narration (`TTS_PROVIDER=web_speech | piper`)**: Reads screen instructions, numbered candidate lists (*"Say 1 for…, say 2 for…"* so voters only speak a number for acoustic privacy), confirmations, and errors. Default **Browser Web Speech API** (0 ms latency, 0 RAM, offline) with pluggable local **Piper TTS** (~60 MB CPU) via `POST /api/v1/ai/tts/`.
  2. **Bilingual STT & Wake-Word Detection (`STT_PROVIDER=web_speech | faster_whisper`)**: Auto-detects **English + Urdu** (`en-PK` / `ur-PK`) spoken numbers, CNIC digits, confirmations, and wake-words (`"hey"`, `"chatbot"`, `"madad"`, plus `F1`/`Space` keyboard fallback). Default Browser Web Speech API with pluggable local **`faster-whisper` (`tiny`/`base` int8)** via `POST /api/v1/ai/stt/` for offline defense backup.
  3. **3-Tier Constrained "AI Brain" (`POST /api/v1/ai/interpret/`)**:
     - **Tier 1 — Deterministic Rule Fast-Path (< 5 ms)**: Instantly resolves exact numbers (`1–9` / `ek–nau`), 13-digit CNICs, `confirm/haan`, `cancel/nahi`, `repeat/dobara`, `back/wapas`, and wake-words with 100% accuracy and zero hallucination.
     - **Tier 2 — Swappable Schema-Constrained LLM (`AI_BRAIN_PROVIDER=ollama | gemini`)**: Default local **Ollama (`qwen2.5:1.5b` or `qwen2.5:3b` Q4)** sized for 16 GB RAM / 2 GB GPU laptops; 1-line `.env` switch to **Gemini Flash** when internet is available, with automatic fallback (`gemini -> ollama -> deterministic rules`). Forced JSON schema enum output strictly constrained by a system context file (`ai_assistant/context/screen_policies.json`) — **never invents free-form values or opinions**.
     - **Mandatory Confirmation & Zero-PII Secrecy (`ADR-012`)**: During ballot selection, the Brain runs **statelessly without voter identity and with ZERO transcript persistence**. It returns `{ action: "SELECT_OPTION", option_number: 3 }` to the React client, which reads back *"You selected option 3. Say confirm to cast."* in the voter's language, and upon confirmation unblinds the RSA token locally and calls unauthenticated `POST /api/v1/voting/ballots/`.
  4. **Always-On Scoped Voice Chatbot (`POST /api/v1/ai/assistant/`)**: Wakes automatically on `"hey"` / `"chatbot"` / `"madad"` (or `F1`), answers strictly from a curated system knowledge file (`ai_assistant/context/voting_rules.json`) + safe read-only session/candidate facts, and strictly refuses partisan or out-of-scope questions.

### DEC-014 (ADR-022): Tactile Standard-Keyboard & Corner-Button Navigation (No Specialized Blind Hardware) — `LOCKED`
- **Decision**: Support full **button-based spatial navigation** alongside voice (STT/TTS) using **ordinary laptop/PC keyboards and matching oversized corner/center UI zones**, because blind voters do not have dedicated Braille/assistive keypads. Voters must be able to navigate every screen and cast a complete NA/PA ballot **using buttons alone** (silent mode / noisy room), **voice alone**, or **any seamless combination of both**.
- **Configurable Tactile Keymap (`TACTILE_KEYMAP`)**: Exact physical key bindings are defined in one centralized frontend config (`TACTILE_KEYMAP`) and mirrored in `ai_assistant/context/screen_policies.json` so the team can easily fine-tune which exact keys feel best on the defense laptop while keeping intuitive physical corner/center landmarks.
- **Default 5-Zone Spatial Key & Screen Layout** (announced aloud in English + Urdu through headphones on every screen):
  - **Big Center / Bottom-Center (`Spacebar` / `Enter` + Giant Center Button)**: **Approve / Select / Confirm** (*"Press the big button in the middle — Spacebar — to approve"* / *"Manzoori ke liye darmiyan wala bara button dabayein"*).
  - **Top-Left Corner (`Esc` + Top-Left Corner Button)**: **Go Back / Cancel** (*"Press the top-left corner button — Escape — to go back"* / *"Wapas jaane ke liye oopar baayein kone ka button dabayein"*).
  - **Top-Right Corner (`Backspace` / `PageDown` + Top-Right Corner Button)**: **Go Forward / Next Step** (*"Press the top-right corner button to go forward"* / *"Aage barhne ke liye oopar daayein kone ka button dabayein"*).
  - **Bottom-Right Corner (`ArrowDown`/`ArrowRight` = Next Option, `ArrowUp`/`ArrowLeft` = Previous Option + Bottom-Right Scroll Button)**: **Scroll/cycle through candidate options** (*"Press the bottom-right corner arrow buttons to scroll through candidates"* / *"Umeedwaron mein aage peeche jaane ke liye neeche daayein kone ke arrow button dabayein"*); every focus change immediately narrates the candidate number, name, party, and symbol through headphones.
  - **Quick Helper Keys (`R` = Repeat Prompt, `F1` = Open Voice Chatbot, `1`–`9` = Direct Option Jump)**: Instant tactile fallbacks for noisy rooms or quick jumps.
- **Implication**: Every voter-facing API response (`ballot-styles`, pre-voting guidance, AI Brain prompts) includes structured tactile navigation cues (`navigation_hints`) paired with bilingual TTS scripts so voice mode and button mode stay 100% synchronized at every step (and zero specialized hardware is required during FYP defense).

### DEC-015 (ADR-023): Production-Grade Layered Architecture, Pagination, Resilience, Transactions & Rich Admin Analytics — `LOCKED`
- **Decision**: Enforce production-level engineering standards across every backend app and the Admin Portal UI (full playbook in [PRODUCTION_ENGINEERING_STANDARDS.md](PRODUCTION_ENGINEERING_STANDARDS.md)):
  1. **Strict Layered Module Architecture**: Every domain app cleanly separates `models.py`, `selectors.py` (read/query/aggregation layer), `services.py` (atomic write/orchestration layer), `serializers.py` (separate read/write/summary schemas), thin `views.py`, `urls.py`, `permissions.py`, `tasks.py`, and shared `core/` utilities.
  2. **Production DRF Pagination, Search, Filtering & Throttling**: Global `StandardResultsSetPagination` (`page_size=25`, `?page_size=` capped at `100`, returning `count`, `total_pages`, `current_page`, `page_size`, `next`, `previous`, `results`), global `DjangoFilterBackend` + `SearchFilter` + `OrderingFilter`, `select_related`/`prefetch_related` N+1 prevention, and Redis-backed scoped DRF throttling.
  3. **Atomic Commit/Rollback, Retries & Fallbacks**: Multi-table operations execute strictly inside `transaction.atomic()` with `select_for_update()` row locks and `transaction.on_commit()` for external side effects; transient infrastructure calls (SMTP/Mailpit, Redis, AI providers) use bounded exponential-backoff retry utilities (`core/resilience.py`) with clean fallbacks and typed custom exceptions (`DomainError`, `ConflictError`, `PreconditionFailedError`, `ImmutabilityViolationError`, `RateLimitExceededError`, `ServiceUnavailableError`) tagged with `X-Request-ID` correlation headers.
  4. **Complete Admin Portal Management Console & Interactive Graphs**: Build a polished, role-aware Admin Portal featuring server-aggregated PostgreSQL analytics endpoints powering live turnout graphs, NA/PA candidate vote-share charts, participation-vs-ballot reconciliation visuals, CSV import health charts, paginated/searchable/sortable management tables, and complete admin governance workflows.

### DEC-016 (ADR-024): 3-Tier Production Database Model Governance, Soft-Archive, Tamper-Evident Ballot Hash Chain & PostgreSQL Immutability Triggers — `LOCKED`
- **Decision**: Govern every database model under a strict **3-tier security and auditability architecture** rather than applying uniform soft-delete columns blindly across sensitive voting tables:
  1. **Tier A — Cryptographic & Strictly Immutable (`AnonymousBallot`, `AuditEvent`, `ElectionEvent`)**:
     - **Zero** `is_deleted`, `deleted_at`, `deleted_by`, `updated_at`, or `updated_by` mutations; **zero** voter or admin FKs on `AnonymousBallot` (`ADR-012` — never store `modified_by = system_admin`).
     - **`AnonymousBallot` Tamper-Evident Integrity & Timing Anonymity**: Stores `token_hash` (unique SHA-256), `blind_signature`, `recorded_by_service = "ANONYMOUS_BALLOT_GATEWAY"`, `receipt_hash`, **SHA-256 hash chain** (`previous_ballot_hash` + `ballot_integrity_hash` per election/constituency so any tampered/missing DB row breaks chain verification), and **minute-bucketed `cast_at`** (prevents exact-millisecond timing correlation with `VotingParticipation`).
     - **PostgreSQL Immutability Triggers**: Enforce `BEFORE UPDATE OR DELETE` PostgreSQL triggers on `AuditEvent`, `ElectionEvent`, and `AnonymousBallot` (applied conditionally when `connection.vendor == "postgresql"` so SQLite unit tests stay fast) so even direct SQL tampering is rejected by PostgreSQL.
  2. **Tier B — Protected Civil Rights & Election Core (`NadraCitizen`, `Voter`, `VoterPollingAssignment`, `Election`, `AdministrativeUser`, `BiometricCredential`, `VotingParticipation`)**:
     - Strictly **non-deletable** (no `is_deleted` column — prevents suppressing voters or hiding elections per `US-003`).
     - Tracks `created_at`, `created_by`, `updated_at`, `updated_by`, row `version` (optimistic locking counter), plus **explicit lifecycle actor/reason columns** for direct SQL backtracking: `BiometricCredential.revoked_by` + `revocation_reason`, `AdministrativeUser.deactivated_at` + `deactivated_by` + `deactivation_reason`, `Election.cancelled_by` + `cancellation_reason`, and `NadraCitizen.last_import` (FK to `DataImport`).
  3. **Tier C — Configurable Setup & Master Entities (`Constituency`, `BlockCode`, `PoliticalParty`, `ElectoralSymbol`, `Candidate`, `PollingStation`, and `DRAFT`-only links)**:
     - Inherit `SoftDeletableAuditModel` adding `is_deleted` (`db_index=True`), `deleted_at`, `deleted_by` (`FK AdministrativeUser`, `on_delete=PROTECT`), `deletion_reason`, and `version` alongside `created_at`/`created_by`/`updated_at`/`updated_by`.
     - Soft-archive is **blocked** once linked to any frozen/non-`DRAFT` election; default manager filters `is_deleted=False` while `all_objects` preserves full historical backtracking.

---

## 2. Open Decisions

*All Phase 1 + AI + Tactile Accessibility + Production Engineering & DB Governance decisions (`ADR-011` through `ADR-024`) are now **LOCKED**.*

---

## 3. Deferred Features ("Later After Core / If Spare Time")

- **DEF-001**: Non-disabled (`is_disabled = False`) general voter flow.
- **DEF-002**: *(Promoted into Core MVP — see `DEC-013 / ADR-021` for Bilingual TTS/STT, Constrained AI Brain & Scoped Wake-Word Chatbot.)*
- **DEF-003**: Additional import file formats beyond CSV (XLSX, JSON).
- **DEF-004**: External NADRA / ECP live API integration.
- **DEF-005**: Cloud hosting (AWS/GCP), S3/MinIO object storage, Prometheus/Grafana/Sentry stacks, statutory ECP certification.
