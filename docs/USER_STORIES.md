# Confirmed User Stories & Backlog

> Formatted for direct import into **Jira** (Epic -> Story -> Acceptance Criteria).
> Status values: `CONFIRMED` | `NEEDS_REFINEMENT` | `DEFERRED`.

---

## Epic 1: Administrative Authentication & Governance (`EPIC-AUTH`)

### US-001: 3-Layer Admin Login (Password + Email OTP + PIN)
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Admin`
- **Story**: As an administrator (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, or `VIEWER`), I want to authenticate using my password, an Email OTP, and my PIN code so that unauthorized users cannot access the admin portal even if one credential is leaked.
- **Acceptance Criteria**:
  1. Step 1 validates email/username + password and triggers a time-limited OTP sent to the admin's `otp_email` (captured locally via Mailpit in Docker Compose or optional SMTP via `.env`).
  2. Step 2 validates the OTP code with attempt limits and expiry.
  3. Step 3 validates the admin's PIN code before issuing an active admin session.
  4. Invalid attempts at any layer are rate-limited and logged in `AuditEvent`.
  5. Failed steps cannot skip ahead or issue a session token.

### US-002: Role-Based Admin Access & Management
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Creator Superuser` / `Super Admin`
- **Story**: As a `CREATOR_SUPERUSER` or `SUPER_ADMIN`, I want to manage admin accounts (create managers/viewers, update OTP email, reset/update PINs) and allow admins to change their own PIN inside the dashboard so that operational duties stay separated and secure.
- **Acceptance Criteria**:
  1. `CREATOR_SUPERUSER` has full access across all admins (including `SUPER_ADMIN`) and system diagnostics.
  2. `SUPER_ADMIN` can manage `ELECTION_MANAGER` and `VIEWER` accounts (OTP email, PIN, active status) and change their own PIN in the dashboard.
  3. `ELECTION_MANAGER` can manage elections, upload CSVs, and view results, but cannot create/edit admin accounts.
  4. `VIEWER` has strictly read-only access to permitted dashboards and results.

### US-003: Admin Immutability & Audit Tracking Guardrails
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `System`
- **Story**: As an election auditor, I want the system to block any admin from deleting voters, deleting elections, or modifying cast ballots, while recording `created_by`, `created_at`, `updated_by`, and `updated_at` across all operational records.
- **Acceptance Criteria**:
  1. No API endpoint or admin action permits deleting `Voter` or `NadraCitizen` records.
  2. No API endpoint or admin action permits deleting `Election` records (only state transitions like `CANCELLED` are allowed).
  3. No API endpoint permits updating or deleting `AnonymousBallot` rows.
  4. All admin-managed models populate `created_at`, `created_by`, `updated_at`, and `updated_by` automatically.

---

## Epic 2: NADRA Citizen Registry & CSV Imports (`EPIC-IMPORT`)

### US-004: Upload, Validate & Permanently Retain NADRA Citizen CSV
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Election Manager` / `Super Admin`
- **Story**: As an `ELECTION_MANAGER`, I want to upload a NADRA citizen `.csv` file, see detailed row-level validation errors if anything is malformed, permanently retain the original CSV file on the server for backtracking, and promote valid records into `NadraCitizen`.
- **Acceptance Criteria**:
  1. Only `.csv` files are accepted; non-CSV or malformed headers return structured validation errors.
  2. Uploaded CSVs are never discarded—saved locally on server storage with `stored_file_reference` (path) and SHA-256 `file_checksum`.
  3. Required columns (`CNIC`, `Full Name`, `Status`, `Disabled`, `Deceased`, `Province`, `City`, `Block Code`, `Serial Number`) are validated per row.
  4. Row-level errors are stored in `ImportRowError` and displayed in the Admin Portal without modifying production `NadraCitizen` rows.
  5. Validated import requires explicit approval/promotion before updating `NadraCitizen`.

### US-005: Re-Upload Outdated NADRA CSV Safely (Deceased Handling)
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Election Manager` / `Super Admin`
- **Story**: As an `ELECTION_MANAGER`, I want to re-upload a newer NADRA CSV file at any time to correct outdated citizen data and mark newly deceased citizens without breaking existing elections or cast votes.
- **Acceptance Criteria**:
  1. Re-upload matches existing `NadraCitizen` rows by protected CNIC lookup.
  2. If a citizen already exists and is NOT deceased, updates are applied cleanly without creating duplicates.
  3. If a citizen is marked deceased in the new CSV, `is_deceased` is set to `True`.
  4. Re-uploading citizen CSV never deletes `NadraCitizen` rows and never alters historical `Voter` or `AnonymousBallot` records.

### US-006: Upload ECP Electoral Setup CSVs
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Election Manager` / `Super Admin`
- **Story**: As an `ELECTION_MANAGER`, I want to upload CSVs for constituencies, block mappings, parties/candidates/symbols (including TTS labels), and polling stations/serial ranges so that an election can be validated and scheduled.
- **Acceptance Criteria**:
  1. Supports `.csv` upload, permanent file path retention, and error reporting for `CONSTITUENCIES`, `BLOCK_MAPPINGS`, `POLITICAL_PARTIES`, `CANDIDATES`, `POLLING_STATIONS`, and `SERIAL_RANGES`.
  2. Cross-reference validation confirms NA/PA types, valid election references, non-overlapping serial ranges, and unique codes before promotion.
  3. Uploaded data is inspectable in the Admin Portal tables.

---

## Epic 3: Election Lifecycle, Strict Reconciliation & Per-Election Voters (`EPIC-ELECTION`)

### US-007: Create, Strictly Reconcile & Schedule Elections
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Election Manager`
- **Story**: As an `ELECTION_MANAGER`, I want to create an election early with scheduled start/end times, have the system strictly block scheduling if NA and PA eligible voter counts mismatch, and transition it through `DRAFT -> SCHEDULED -> OPEN -> CLOSED -> TALLYING -> CERTIFIED` (or `SUSPENDED` / `CANCELLED`).
- **Acceptance Criteria**:
  1. Elections can be created ahead of time and follow `scheduled_start_at` and `scheduled_end_at` (UTC + timezone), with configurable `MIN_ELECTION_LEAD_HOURS` (`0` in dev/demo, `24` in production).
  2. PostgreSQL constraint enforces at most one `OPEN` election at a time.
  3. **Strict Reconciliation Gate**: Advancing an election out of `DRAFT` is blocked with clear validation errors if any NA constituency's eligible voter count does not match the sum of its child PA constituencies' counts or if block mappings are incomplete.
  4. Configuration changes are frozen once `SCHEDULED`/`OPEN`; every state change records an immutable `ElectionEvent`.

### US-008: Election-Scoped Voter Materialization
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `System`
- **Story**: As the voting backend, when a disabled living citizen authenticates for an active election, I want to ensure a dedicated `Voter` row exists for `(election, citizen)` with resolved NA/PA constituencies and polling assignment so that each election tracks voter participation independently across years.
- **Acceptance Criteria**:
  1. `Voter` enforces unique `(election, citizen)`.
  2. Same citizen voting in 3 separate elections results in 3 distinct `Voter` rows (one per election).
  3. Citizens with `is_deceased = True` or `is_disabled = False` (in MVP) are rejected before `Voter` participation is authorized.
  4. NA and PA constituencies and `PollingStation` (via `PollingStationSerialRange`) are resolved from `ElectionBlockMapping` and citizen `serial_number`.

---

## Epic 4: Accessible Biometric Authentication & Guided Voting (`EPIC-BIOMETRIC`)

### US-009: WebAuthn Fingerprint Enrollment
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Admin / Polling Operator`
- **Story**: As an admin/operator setting up the defense demo, I want to enroll a disabled citizen's laptop fingerprint via WebAuthn against their permanent `NadraCitizen` record so that they can authenticate biometrically across all elections.
- **Acceptance Criteria**:
  1. Server generates cryptographic WebAuthn registration challenge bound to `NadraCitizen.id`.
  2. Browser prompts laptop fingerprint sensor (`navigator.credentials.create`) and returns attestation.
  3. Backend verifies attestation and stores public key + `credential_id` + `sign_count` in `BiometricCredential` linked to `NadraCitizen` (never raw fingerprint images).

### US-010: Dual Voter Authentication (Fingerprint-First & CNIC-First)
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Visually Impaired Voter`
- **Story**: As a visually impaired voter on the guided pre-voting screen, I want to either place my finger directly on the scanner (to open my voting dashboard automatically) or enter my CNIC first and then scan my fingerprint so that authentication is both effortless and impossible to spoof with just a copied CNIC.
- **Acceptance Criteria**:
  1. Guided pre-voting page keeps fingerprint scan ready/accessible before entering the ballot view.
  2. **Fingerprint-first**: Discoverable WebAuthn credential (`userHandle` / `credential_id`) identifies `NadraCitizen`, verifies `is_deceased = False` and `is_disabled = True`, materializes/loads the election `Voter` row, and opens the dashboard.
  3. **CNIC-first**: Entering CNIC locates `NadraCitizen` (rejects unknown/deceased/ineligible) and issues a targeted WebAuthn challenge for that citizen's credential before opening the dashboard.
  4. Fingerprint verification is mandatory in both paths (CNIC alone never grants voting access).

### US-011: Timed Voting Session Middleware
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `System`
- **Story**: As a system security architect, I want voting sessions to enforce idle and absolute time limits via backend middleware so that an abandoned voting booth automatically terminates and cannot be hijacked by the next person.
- **Acceptance Criteria**:
  1. Authenticated voter sessions track `issued_at`, `last_activity_at`, and `expires_at`.
  2. Middleware rejects expired/revoked voter sessions with HTTP `401` (`VOTER_SESSION_EXPIRED`).
  3. Logging out or completing both NA & PA ballots revokes the active session immediately.

---

## Epic 5: Anonymous Blind-Signed Voting & Results (`EPIC-VOTING`)

### US-012: Independent NA & PA Blind-Signed Ballot Issuance & Casting (with TTS Metadata)
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Visually Impaired Voter`
- **Story**: As an authenticated eligible voter, I want to cast one NA ballot and one PA ballot independently using blind-signed tokens—with accessible TTS metadata for candidates and symbols—so that I can vote independently without anyone ever linking my identity to my vote.
- **Acceptance Criteria**:
  1. Ballot API returns candidates for the voter's resolved NA/PA constituencies along with `tts_label`, `accessible_description`, and `confirmation_prompt` fields for browser Web Speech API / screen readers.
  2. Casting NA does not block or auto-complete PA (partial participation supported).
  3. Requesting blind signature atomically marks `VotingParticipation` as consumed for `(election, voter, assembly_type)` inside `transaction.atomic()`.
  4. Submitting the unblinded `(token, signature, candidate)` to the anonymous cast endpoint validates the RSA signature, enforces unique `token_hash`, and persists an immutable `AnonymousBallot` with NO voter foreign key.
  5. Double-voting attempts for the same assembly return `409 Conflict` (`ALREADY_VOTED`).

### US-013: Live Tally, Interactive Analytics Graphs, Reconciliation & Complete Admin Management Portal
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Election Manager` / `Super Admin` / `Viewer`
- **Story**: As an administrator (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, or `VIEWER`), I want a polished, full-featured Admin Portal with paginated/searchable/sortable management tables, live interactive graphs and charts (turnout, NA/PA candidate vote shares, hourly voting velocity, reconciliation status, CSV import health, admin security metrics), and complete role-scoped operational controls so that the entire election lifecycle can be managed and demonstrated transparently during the defense.
- **Acceptance Criteria**:
  1. Candidate tallies and chart datasets are computed server-side via PostgreSQL aggregations over immutable `AnonymousBallot` and `VotingParticipation` counts (zero raw-ballot client downloads, zero voter-to-ballot linkage).
  2. Reconciliation compares `Total Participation Consumed` vs `Total AnonymousBallots Received` per constituency and surfaces a clear visual status (`MATCHED` / `MISMATCH`).
  3. All Admin Portal management tables (admins, citizens, per-election voters, constituencies, blocks, candidates, polling stations, CSV imports, row errors, audit events) use `StandardResultsSetPagination` (`page_size` selectable up to 100), live search, filtering, and ordering.
  4. Admin Portal presents interactive graphs (bar/pie/line charts + KPI cards), confirmation dialogs, clear accessible error toasts (with `request_id`), and strictly enforces 4-tier RBAC (read-only for `VIEWER`, full operations for authorized roles).

---

## Epic 6: Bilingual AI Voice Engine, Constrained Brain & Scoped Chatbot (`EPIC-AI` — `ADR-021`)

### US-014: Bilingual Headphone TTS & Numbered Privacy-Preserving Ballot Prompts
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Completely Blind Voter`
- **Story**: As a completely blind voter wearing headphones, I want the system to speak screen instructions, errors, and numbered candidate lists in English or Urdu so that nobody nearby hears my candidate options and I can vote simply by saying an option number instead of a candidate's name.
- **Acceptance Criteria**:
  1. All voting screens, errors, and candidate lists include bilingual English + Urdu TTS scripts (`tts_label`, `tts_label_ur`, `confirmation_prompt`, `confirmation_prompt_ur`).
  2. Candidate options are narrated with sequential numbers (*"Say 1 for…, say 2 for…"* / *"1 bolein… ke liye"*).
  3. Primary playback uses instant Browser Web Speech API (`TTS_PROVIDER=web_speech`) with pluggable local Piper neural TTS (`POST /api/v1/ai/tts/`) via `.env`.

### US-015: Bilingual STT & 3-Tier Constrained "AI Brain" Intent Router
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Completely Blind Voter`
- **Story**: As a visually impaired voter speaking naturally in English or Urdu (numbers, CNIC digits, or commands like *"pick the third one"* / *"teesra chunein"*), I want an instant constrained AI Brain to map my speech strictly to a valid screen action and read back my selection for confirmation before casting my anonymous ballot.
- **Acceptance Criteria**:
  1. Captures speech via Browser Web Speech API (`en-PK`/`ur-PK`) or local `faster-whisper` backup (`POST /api/v1/ai/stt/`).
  2. `POST /api/v1/ai/interpret/` runs a <5 ms deterministic English/Urdu fast-path for exact numbers, CNICs, and core commands, falling back to a JSON-schema-constrained LLM (`AI_BRAIN_PROVIDER=ollama | gemini`, swappable via `.env`) bound strictly to `screen_policies.json`.
  3. The AI Brain never invents free-form values or opinions and never persists or links voter identity to ballot selections (`ADR-012`).
  4. On candidate selection, the frontend reads back *"You selected option N. Say confirm to cast or cancel to choose again"* before unblinding the RSA token and calling `POST /api/v1/voting/ballots/`.
  5. Low-confidence or ambiguous speech never guesses a vote; it triggers a safe repeat/clarify prompt.

### US-017: Always-On Scoped Wake-Word Voice Chatbot (`"Hey"` / `"Chatbot"` / `"Madad"`)
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Visually Impaired Voter`
- **Story**: As a voter who gets stuck or has a question at any point, I want to say `"chatbot"`, `"hey"`, or `"madad"` (or press `F1`) so an in-system voice assistant opens automatically and guides me strictly using verified system rules and safe read-only booth data.
- **Acceptance Criteria**:
  1. Wake-word listener (plus `F1`/`Space` keyboard fallback for noisy rooms) opens the voice assistant from any voter screen without losing ballot state.
  2. `POST /api/v1/ai/assistant/` answers strictly from curated `voting_rules.json` + safe read-only context (voting steps, session time remaining, candidate info) in English or Urdu.
  3. Strictly refuses partisan or out-of-scope questions (*"Who should I vote for?"*) with an approved neutral message.

### US-018: Tactile Standard-Keyboard & Corner-Button Navigation (No Specialized Hardware — `ADR-022`)
- **Status**: `CONFIRMED` | **Priority**: `Must Have` | **Role**: `Completely Blind Voter`
- **Story**: As a blind voter using a standard laptop or PC without a specialized Braille keyboard, I want TTS instructions to guide me using easily felt corner and center buttons (e.g., big center button to approve/confirm, top-left corner to go back, top-right corner to go forward, bottom-right corner arrows to scroll through candidates) so that I can independently navigate, select the right candidate, and cast my ballot silently or alongside voice commands.
- **Acceptance Criteria**:
  1. Centralized configurable `TACTILE_KEYMAP` & matching 5-zone corner/center UI layout maps ordinary standard-keyboard landmarks consistently on every voter screen (default: **Big Center `Space`/`Enter`** = Approve/Confirm, **Top-Left `Esc`** = Back/Cancel, **Top-Right `Backspace`/Next** = Forward/Next, **Bottom-Right `Arrow` keys** = Scroll/Cycle options, **`R`** = Repeat TTS, **`F1`** = Chatbot, **`1`–`9`** = Direct option select) and allows easy remapping for the defense laptop.
  2. Moving focus through candidate options with the bottom-right scroll keys immediately speaks the focused candidate's option number, name, party, and symbol through headphones in English or Urdu.
  3. Pressing the big center button selects/approves the focused option and triggers mandatory spoken read-back confirmation (*"You selected Option N... Press the big button in the middle to confirm, or top-left to go back"*) before RSA unblinding and anonymous ballot submission.
  4. A blind voter can complete the entire guided pre-voting -> NA ballot -> PA ballot -> receipt flow using **buttons alone** (100% silent mode), **voice alone**, or **mixed voice + buttons**.
  5. All voter API responses and `screen_policies.json` include matching bilingual tactile `navigation_hints` so voice and button controls stay 100% synchronized.

---

## Epic 7: Sprint 8 Admin Governance, Maker-Checker Approvals, Media & AI/Voice Overhaul (`EPIC-GOV` — `DONE`)

### US-019: Revised Role Governance, Maker-Checker Approval Queue & 4-Way Conservation Audit (`ADR-024`)
- **Status**: `DONE` *(Verified on PG16 2026-12-27)* | **Priority**: `Must Have` | **Role**: `Creator Superuser` / `Super Admin` / `Election Manager`
- **Story**: As a `SUPER_ADMIN`, I want to block `ELECTION_MANAGER` accounts from directly mutating Citizens, Voters, Elections, or electoral master records, route all sensitive mutations through a mandatory 8-type **Maker-Checker 4-Eyes Approval Queue** (`SUPER_ADMIN`-only approvals with zero self-approval and `CREATOR_SUPERUSER` excluded from sign-off), seal `EligibleVoterSnapshot` upon election opening approval, protect `AnonymousBallot` with a SHA-256 hash chain and PostgreSQL 16 immutability triggers, and enforce a 4-Way Conservation Audit gate before certification.
- **Acceptance Criteria**:
  1. `ELECTION_MANAGER` cannot directly create, edit, or soft-delete `NadraCitizen`, `Voter`, `Election`, or Tier-C master records; mutations return `202 Accepted` with a pending `ChangeApprovalRequest` (`ELECTION_TRANSITION`, `CITIZEN_CREATE`, `CITIZEN_UPDATE`, `CITIZEN_SOFT_DELETE`, `CSV_PROMOTE`, `MASTER_CREATE`, `MASTER_UPDATE`, `MASTER_SOFT_DELETE`) validated against strict per-model field allowlists.
  2. Only a distinct `SUPER_ADMIN` (`reviewed_by != requested_by`) can approve or reject requests; self-approval and `CREATOR_SUPERUSER` approval attempts return `403`.
  3. Opening an election atomically seals `EligibleVoterSnapshot` per constituency; `AnonymousBallot`, `AuditEvent`, and `ElectionEvent` are guarded by PostgreSQL 16 `BEFORE UPDATE OR DELETE` immutability triggers; and `GET /api/v1/results/elections/<id>/conservation/` enforces `EligibleVoterSnapshot >= VotingParticipation == BallotIssuance == AnonymousBallot == sum(CandidateTally)` plus SHA-256 hash-chain validity before certification.

### US-020: Party Flag & Symbol Image/SVG Uploads, Themed Confirm Modals & Row-Click Detail Drawers
- **Status**: `DONE` *(Verified 2026-12-18)* | **Priority**: `Must Have` | **Role**: `Admin` / `Visually Impaired Voter`
- **Story**: As an administrator, I want to upload image or SVG files for Political Party Flags and Electoral Symbols, click any row in any Admin table to open a full-detail side drawer, and confirm destructive/lifecycle actions (Suspend, Close, Mark Deceased, Revoke) inside a themed Confirm/Cancel modal rather than default browser alerts.
- **Acceptance Criteria**:
  1. Admin Portal supports uploading PNG/JPEG/SVG Party Flags and Electoral Symbols and renders them cleanly in Admin tables and on Voter Booth NA/PA ballots.
  2. Zero browser default `window.confirm` / `alert` popups remain anywhere in the Admin Portal; all confirmations use our Unified Civic Emerald themed Radix modal.
  3. Clicking any data row across all Admin tables opens a slide-over side detail drawer displaying complete metadata, relations, audit fields, and permitted actions.
  4. Whenever any Admin side drawer or modal is open, form validation and API errors render clearly **inside that open drawer/modal** (never obscured on the background page behind the overlay).
  5. All 7 CSV import flows (`NADRA_CITIZENS`, `CONSTITUENCIES`, `BLOCK_MAPPINGS`, `PARTIES`, `CANDIDATES`, `POLLING_STATIONS`, `SERIAL_RANGES`) are verified live end-to-end through the Admin UI.

### US-021: Production-Grade Single-Voice TTS, Echo-Safe / Barge-In STT, Action-First Voice Routing & Grounded Gemini/Ollama AI Assistant (`EVOT-88`, `EVOT-94`)
- **Status**: `DONE` *(Verified on PG16 92/92 pytest & Live Browser QA 2026-12-27)* | **Priority**: `Must Have` | **Role**: `Completely Blind Voter`
- **Story**: As a completely blind voter using the booth in Urdu or English, I want consistent single-voice neural audio with echo-safe default speech recognition (and opt-in headphone full-duplex barge-in via `Alt+B`), action-first voice routing that executes spoken numbers and commands directly on the active screen, and a grounded always-available bilingual AI assistant backed by `gemini-3.5-flash-lite` with automatic local Ollama `qwen2.5:1.5b` offline failover.
- **Acceptance Criteria**:
  1. **Echo-Safe Default STT & Opt-In Headphone Barge-In**: `SttVoiceEngine` defaults to Speaker Echo-Safe half-duplex mode with TTS Echo Suppression Guard to eliminate speaker self-triggering, while `Alt+B` toggles Headphone Full-Duplex Barge-In; browser Web Speech API (`en-PK`/`ur-PK`) is backed by optional `faster-whisper` at `POST /api/v1/ai/stt/`.
  2. **Action-First Screen-Aware Voice Routing (`POST /api/v1/ai/route/`)**: Supports `source: "voice_command" | "chat_drawer"` with question-safe universal command execution — spoken digits and control phrases (`cancel`, `delete`, `remove`, `clear`, `go back`, `confirm`, `repeat`, etc.) execute directly on the active screen without hijacking genuine procedural questions.
  3. **3-Layer Hybrid Routing with Live Gemini + Offline Ollama Failover**: Layer 1 `<5 ms` deterministic EN/UR/Roman-UR command fast-path -> Layer 2 curated rules (`voting_rules.json` / `booth_assistant_manual.md`, `<10 ms`) + partisan guard -> Layer 3 structured JSON LLM (`gemini-3.5-flash-lite` with `thinkingLevel: MINIMAL` primary -> local Ollama `qwen2.5:1.5b` with `num_ctx: 4096` automatic failover) guarded by the `screen_policies.json` Policy Firewall and zero ballot transcript logging (`ADR-012` / `ADR-021`).
  4. **Strict Single-Voice Neural TTS (`v3:` Cache, Zero SAPI Fallback)**: Locks `ur-PK-UzmaNeural` (Urdu) and `en-GB-SoniaNeural` (English) with zero browser `window.speechSynthesis` fallback, `15s` backend timeout, `3` retries, `240/min` throttle, `125` pre-warmed clips, and 4-Priority × 3-Persistence `TtsQueueEngine` (non-interruptible sequential CNIC digit echo + 2.5s full-CNIC read-back).
  5. **Unified Bilingual Errors & Nastaliq Typography**: Single-source bilingual error catalog (`accessible_message_en`/`ur`) across all endpoints and unified `Gulzar` Nastaliq font everywhere (including `<header dir="ltr">` inside `<html dir="rtl">`).

### US-022: Dedicated Per-Block Assigned Serial Number Registry & Uniqueness Enforcement (`EVOT-90`)
- **Status**: `DONE` *(Verified on PG16 2026-12-18)* | **Priority**: `Must Have` | **Role**: `System` / `Admin`
- **Story**: As a system architect, I want a dedicated `BlockSerialAssignment` registry model storing `(block_code, serial_number, citizen_id)` with a composite unique key on `(block_code, serial_number)` so that CNIC remains globally unique across all citizens while each `serial_number` is strictly unique within a single census block with fast indexed queries of all assigned serial numbers.
- **Acceptance Criteria**:
  1. `BlockSerialAssignment` enforces a PostgreSQL composite unique constraint on `(block_code, serial_number)` and stores the assigned `citizen` reference (1-to-1 / FK).
  2. Creating or updating a citizen (or validating/promoting a `NADRA_CITIZENS` CSV) atomically registers/updates the `(block_code, serial_number, citizen)` entry and rejects any duplicate `(block_code, serial_number)` with a clear `409 Conflict` (`DUPLICATE_BLOCK_SERIAL_NUMBER`) error surfaced inside the open Admin drawer or `ImportRowError`.
  3. Assigned serial numbers per block can be queried cleanly and quickly for Admin inspection and duplicate prevention without scanning full voter tables.

### US-023: Non-Wrapping Booth Header, Comfortable Session Duration & Vote-Status Auto-Resume (`EVOT-91`, `EVOT-92`)
- **Status**: `DONE` *(Verified Live Browser QA 2026-12-18)* | **Priority**: `Must Have` | **Role**: `Completely Blind Voter`
- **Story**: As a visually impaired voter switching between Urdu and English or returning after an interruption/logout, I want the top navigation bar to stay strictly on a single line without wrapping, have sufficient session time to vote comfortably, and automatically resume at the exact right step based on my NA/PA vote status rather than restarting from scratch.
- **Acceptance Criteria**:
  1. Switching between Urdu and English (`Tab`) keeps `BoothHeader` locked on a single horizontal row with zero wrapping onto a second line on standard laptop viewports.
  2. Default voter session timeout is increased (e.g. 10 minutes, configurable via `.env`) so blind voters have comfortable time without rushing.
  3. On login/mount or navigation back, the booth checks live NA/PA vote status and jumps directly to the voter's exact pending step (e.g., directly to PA Ballot if NA is already `CAST`; never forcing the voter back to the basic start).

---

## Epic 8: Deferred Backlog (`EPIC-DEFERRED` — Post-MVP)

### US-016: Non-Disabled General Voter Support (`DEFERRED`)
- **Status**: `DEFERRED` | **Priority**: `Later`
- **Story**: As an election manager, I want to enable voting for non-disabled citizens (`is_disabled = False`) once the accessible flow is complete.
