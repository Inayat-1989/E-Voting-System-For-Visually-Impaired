# Architecture Decision Records and Open Questions

## 1. Confirmed architectural decisions

### ADR-001: API-first backend

Decision:

Use Django REST Framework.

Reason:

The frontend will be developed separately and will
consume backend APIs.

Django templates are not part of the target application.

Status: ACCEPTED

### ADR-002: Modular monolith

Decision:

Use one Django project with multiple domain-oriented apps.

Reason:

This preserves transaction consistency and reduces
initial deployment complexity.

Status: ACCEPTED

### ADR-003: PostgreSQL

Decision:

Use PostgreSQL as the primary database.

Reason:

Relational integrity, transactions, constraints,
locking and concurrency support.

Status: ACCEPTED

### ADR-004: Election-specific relationships

Decision:

Separate permanent electoral entities from
election-specific configurations.

Examples:

- Constituency / ElectionConstituency
- Candidate / ElectionCandidate
- PollingStation / ElectionPollingStation
- BlockCode / ElectionBlockMapping

Reason:

Preserve historical election configurations.

Status: ACCEPTED

### ADR-005: CSV-based external data

Decision:

Use CSV uploads for NADRA and ECP data.

No direct NADRA or ECP API integration in the
initial implementation.

Status: ACCEPTED

### ADR-006: Separate voter and administrator identities

Decision:

Create a custom administrative user model.

Do not use Voter as the administrative user model.

Status: ACCEPTED

### ADR-007: Fingerprint authentication

Decision:

Support fingerprint authentication through a
protected biometric architecture.

Do not store ordinary fingerprint hashes as
biometric matching credentials.

Do not expose raw fingerprint data through public APIs.

Status: ARCHITECTURE ACCEPTED;
PROVIDER DETAILS PENDING

### ADR-008: Immutable ballots

Decision:

Accepted ballots must not be updated or deleted
through ordinary application operations.

Status: ACCEPTED

### ADR-009: Historical election preservation

Decision:

Completed and cancelled elections must remain
available for authorized historical review.

Do not overwrite old election configuration.

Status: ACCEPTED

### ADR-010: Docker

Decision:

Containerize the application and its supporting
infrastructure.

Status: ACCEPTED

## 2. Phase 1 Decisions Resolved for FYP (See Workspace `docs/AGREED_DECISIONS.md`)

> [!NOTE]
> All `ADR-011` through `ADR-020` open questions below were resolved during the Phase 1 `/grill-me` architecture review. The authoritative living specifications now live in the workspace root `/docs/` (`PROJECT_MASTER_CONTEXT.md`, `AGREED_DECISIONS.md`, `ARCHITECTURE_AND_MODELS_SPEC.md`, `USER_STORIES.md`, `SPRINT_TASKS_AND_QA.md`, `AGENTS.md`).

### ADR-011: Biometric provider and data format

Resolution (FYP):

- Use **WebAuthn/FIDO2** against the laptop's built-in fingerprint sensor via a pluggable `BiometricProvider` boundary.
- Attach `BiometricCredential` to permanent `NadraCitizen` so enrolled fingerprints work across elections.
- Support both **Fingerprint-first** (discoverable credential) and **CNIC-first** -> fingerprint verification on an abstracted guided pre-voting screen with timed voting session middleware.

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-012: Ballot anonymity protocol

Resolution (FYP):

- Use **RSA blind-signed one-time ballot tokens** (`VotingParticipation` atomic lock + blind signing in `cryptography`/`voting`, followed by unauthenticated anonymous submission into `AnonymousBallot` with unique `token_hash` and zero voter/citizen foreign key).

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-013: Administrative authentication

Resolution (FYP):

- 3-layer sequential authentication: **Password -> Email OTP** (local Mailpit in Docker Compose, optional SMTP via `.env`) **-> PIN code** (editable in dashboard).
- 4-tier RBAC: `CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`, with strict immutability guardrails (no deleting voters/citizens/elections, no modifying cast votes).

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-014: Election scheduling

Resolution (FYP):

- Early election creation allowed; opens/closes per `scheduled_start_at` / `scheduled_end_at` (UTC + timezone).
- PostgreSQL constraint enforces at most one `OPEN` election at a time.
- Minimum lead time (`MIN_ELECTION_LEAD_HOURS`) is configurable (`0` in dev/demo, `24` in production).

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-015: Serial-number allocation

Resolution (FYP):

- Configurable `PollingStationSerialRange(election, polling_station_constituency, block_code, serial_start, serial_end)` with non-overlapping DB/validation checks, defaulting to 100-voter ranges for generated demo data.

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-016: Registered voter reconciliation

Resolution (FYP):

- **Strict blocking validation**: Every block code maps to both NA and PA. Any mismatch between NA eligible voter counts and the sum of child PA eligible voter counts (or incomplete mappings) blocks scheduling/advancing the election with an actionable error.

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-017: Hosting provider

Resolution (FYP):

- **100% local laptop deployment** via Docker Compose (PostgreSQL 16, Redis, Django/DRF, Celery worker, Mailpit, local volumes — no AWS or cloud hosting).

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-018: File retention

Resolution (FYP):

- `.csv`-only import support for core MVP. Uploaded CSV files are **never discarded** — stored permanently on local server storage with saved path (`stored_file_reference`) and SHA-256 checksum (`file_checksum`) for full backtracking.

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-019: Frontend architecture

Resolution (FYP):

- Separate React + Vite + TypeScript frontend (Admin Portal + Accessible Voting Booth) consuming versioned DRF `/api/v1/` APIs.
- Backend returns structured **TTS metadata** (`tts_label`, `accessible_description`, `confirmation_prompt`); Frontend drives live speech via Browser Web Speech API, with full interactive TTS/STT voice-command navigation scheduled in Sprint 8+.

Status: ACCEPTED (LOCKED FOR FYP)

### ADR-020: Election operational certification

Resolution (FYP):

- Scoped to a production-oriented **Final Year Project (FYP)** with live demo voting during defense presentation (statutory national ECP certification deferred).

Status: ACCEPTED (LOCKED FOR FYP)

## 3. Rules for future architectural changes

1. Every major architectural change must have a reason.
2. Security-critical decisions must be documented.
3. Database changes must include migration plans.
4. Historical data must not be silently overwritten.
5. Breaking API changes must be versioned.
6. New dependencies must be reviewed.
7. New services must justify their operational complexity.
8. Critical election workflows require tests.
9. No unreviewed change may weaken ballot secrecy.
10. Production changes must be auditable.

## 4. Project development rule

The documentation is the architectural baseline.

When implementation reveals a necessary change:

1. Identify the problem.
2. Propose the new design.
3. Evaluate security and data-integrity consequences.
4. Update the relevant documentation.
5. Record the decision.
6. Implement the change.
7. Add appropriate tests.