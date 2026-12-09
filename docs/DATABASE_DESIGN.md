# Database Design

## 1. Database engine

PostgreSQL.

All critical relational constraints must be enforced by
the database wherever possible.

Use UUID primary keys for most internal entities.

Use meaningful external identifiers as unique business keys,
not necessarily as primary keys.

Examples:

- NA-01
- PA-01
- STATION-001
- CAND-001

## 2. Shared model conventions

Ordinary mutable entities should inherit from `core.UUIDTimeStampedModel` or `core.AuditTrackedModel`.

Base fields (`UUIDTimeStampedModel`):

- id: UUID primary key
- created_at: DateTime, automatically populated
- updated_at: DateTime, automatically updated

Tracked operational entities (`AuditTrackedModel` extending `UUIDTimeStampedModel`):

- created_by: nullable foreign key to `accounts.AdministrativeUser` (`PROTECT`)
- updated_by: nullable foreign key to `accounts.AdministrativeUser` (`PROTECT`)

Entities requiring controlled soft deletion (configuration only; NEVER voters, citizens, elections, or ballots) may additionally have:

- deleted_at: nullable DateTime
- deleted_by: nullable foreign key to administrative user

Soft deletion must not be used for immutable electoral records, citizens, voters, elections, or historical records.

Use explicit statuses for entities whose lifecycle is business-related.

## 3. Accounts application

### AdministrativeUser

Purpose:
Represents administrative and operational users.

Proposed fields:

- id (UUID)
- email
- otp_email (target email for Layer-2 OTP delivery)
- username
- password (strong Argon2/PBKDF2 hash)
- pin_hash (hashed Layer-3 PIN; changeable in dashboard)
- pin_updated_at
- role (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`)
- first_name
- last_name
- is_active
- is_staff
- is_superuser
- last_login
- created_at
- updated_at

Requirements:

- Custom Django user model (`AUTH_USER_MODEL = "accounts.AdministrativeUser"`).
- Defined before initial migrations.
- 3-layer sequential login: Password -> Email OTP -> PIN.
- No default public registration.
- 4-tier RBAC (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`).

### AdminOTPChallenge

Purpose:
Tracks short-lived Email OTP challenges during Layer-2 admin login.

Fields:

- id (UUID)
- user (FK to `AdministrativeUser`)
- challenge_token_hash
- otp_hash
- attempts
- expires_at
- verified_at
- created_at

### Role

Fields:

- id
- name
- code
- description
- is_active
- created_at
- updated_at

### Permission / RolePermission

Use Django's permission framework where appropriate.

Sensitive operations must additionally enforce domain-specific
authorization and separation of duties.

### UserSession

Fields:

- id
- user
- session_identifier_hash
- created_at
- expires_at
- last_activity_at
- revoked_at
- ip_address, subject to privacy policy
- user_agent
- device_identifier, if appropriate

Do not store raw authentication secrets.

## 4. Voters application

### NadraCitizen

Purpose:
Represents the permanent, updatable civil-registry citizen record imported from NADRA CSVs (separated from per-election `Voter` rows).

Fields (inherits `AuditTrackedModel`):

- id (UUID)
- cnic_encrypted
- cnic_lookup_hash (HMAC-SHA256 deterministic lookup, unique)
- full_name
- civil_status (`ACTIVE`, `SUSPENDED`)
- is_disabled (bool — MVP initially admits `is_disabled = True`)
- is_deceased (bool — deceased citizens cannot log in or vote)
- province
- city
- block_code
- serial_number
- last_import (nullable FK to `imports.DataImport`)
- created_at, created_by, updated_at, updated_by

Constraints:

- `cnic_lookup_hash` must be unique.
- CNIC format must be validated (13 digits).
- Re-uploading a NADRA CSV safely updates living citizens and marks newly deceased citizens without deleting rows or modifying historical `Voter` / `AnonymousBallot` records.

### Voter

Purpose:
Represents an election-specific voter materialization for a living eligible `NadraCitizen` in a specific `Election` (e.g., 20 disabled citizens across 3 elections = 60 `Voter` rows).

Fields:

- id (UUID)
- election (FK to `elections.Election`)
- citizen (FK to `voters.NadraCitizen`)
- na_constituency (FK to `constituencies.ElectionConstituency`)
- pa_constituency (FK to `constituencies.ElectionConstituency`)
- polling_assignment (nullable FK to `polling.VoterPollingAssignment`)
- voter_status
- created_at
- updated_at

Constraints:

- Unique `(election, citizen)`.
- `citizen.is_deceased` must be `False` and `citizen.is_disabled` must be `True` (in MVP) at materialization and login.
- Admins CANNOT delete `NadraCitizen` or `Voter` records.

### ElectoralRollRecord

Purpose:
Preserves the source electoral-roll row provenance per import.

Fields:

- id
- citizen (FK to `NadraCitizen`)
- source_import
- source_row_number
- source_record_identifier
- original_block_code
- original_serial_number
- source_status
- source_data_reference
- imported_at

### BiometricCredential

Purpose:
Stores WebAuthn/FIDO2 public-key credentials and metadata attached to permanent `NadraCitizen` so enrolled fingerprints work across all future elections.

Fields (inherits `AuditTrackedModel`):

- id (UUID)
- citizen (FK to `voters.NadraCitizen`)
- credential_id (unique base64url; supports discoverable Fingerprint-first lookup)
- public_key (COSE public key bytes/base64)
- sign_count (replay counter)
- aaguid
- biometric_provider (`WEBAUTHN`, `SIMULATED`)
- enrolled_at
- expires_at
- revoked_at
- verification_status
- created_at, created_by, updated_at, updated_by

Do not store ordinary fingerprint hashes or raw fingerprint images in the database.

### VotingParticipation

Purpose:
Tracks whether an eligible election `Voter` has consumed their authorization to vote for each assembly.

Fields:

- id
- election
- voter (`voters.Voter`)
- assembly_type (`NA` | `PA`)
- authorization_status (`NOT_ISSUED` | `ISSUED` | `REVOKED`)
- issued_at
- consumed_at
- revoked_at
- created_at

Unique constraint:

    election + voter + assembly_type

IMPORTANT:

This table must not contain candidate selections or
ballot contents.

Its relationship with anonymous ballot records is decoupled
through RSA blind-signed one-time ballot tokens (`ADR-012`).

## 5. Elections application

### Election

Fields:

- id
- election_code
- title
- description
- timezone
- scheduled_start_at
- scheduled_end_at
- actual_opened_at
- actual_closed_at
- status
- configuration_version
- configuration_frozen_at
- approved_at
- approved_by
- created_at
- updated_at

Statuses:

- DRAFT
- SCHEDULED
- OPEN
- SUSPENDED
- CLOSED
- TALLYING
- CERTIFIED
- CANCELLED

Constraints:

- End time must be later than start time.
- Election code must be unique.
- Only authorized state transitions are permitted.
- No overlapping active election windows.
- At most one election may be OPEN at a time.

The no-overlap rule must be enforced at database level,
not just through application validation.

Use PostgreSQL range/exclusion constraints where appropriate.

### ElectionEvent

Purpose:
Immutable record of election lifecycle transitions.

Fields:

- id
- election
- previous_status
- new_status
- performed_by
- reason
- occurred_at
- metadata

Election events must not be deleted through ordinary
application operations.

## 6. Constituencies application

### Constituency

Purpose:
Permanent geographical constituency identity.

Fields:

- id
- constituency_code
- assembly_type
- province
- city
- geographical_description
- is_active
- created_at
- updated_at

Examples:

- NA-01
- PA-01

Constraints:

- Unique constituency_code.
- Assembly type must be NATIONAL or PROVINCIAL.
- Constituency code prefix must match assembly type.

### ElectionConstituency

Purpose:
Connects a permanent constituency to a particular election.

Fields:

- id
- election
- constituency
- registered_voters_count
- configuration_status
- created_at
- updated_at

Unique constraint:

    election + constituency

Registered voter count must be calculated from validated
election eligibility data.

It must not be manually trusted as an independent source.

### BlockCode

Purpose:
Represents a geographical electoral block.

Fields:

- id
- code
- province
- city
- is_active
- created_at
- updated_at

Unique constraint:

    code

### ElectionBlockMapping

Purpose:
Defines the NA and PA constituency mapping for a block
in a particular election.

Fields:

- id
- election
- block_code
- na_election_constituency
- pa_election_constituency
- source_import
- created_at
- updated_at

Unique constraint:

    election + block_code

Validation:

- NA assignment must reference a NATIONAL constituency.
- PA assignment must reference a PROVINCIAL constituency.
- Both must belong to the same election.
- Mapping must not be modified after configuration freeze.

## 7. Candidates application

### Candidate

Purpose:
Permanent candidate identity.

Fields:

- id
- candidate_identity_code
- cnic
- full_name
- province
- city
- created_at
- updated_at

CNIC matching rules must allow one person to have
multiple election candidacy records.

Candidate identity and candidacy must never be confused.

### PoliticalParty

Fields:

- id
- party_code
- name
- abbreviation
- description
- logo
- is_active
- created_at
- updated_at

### ElectoralSymbol

Fields:

- id
- symbol_code
- title
- description
- image
- accessible_description
- tts_text
- audio_asset
- created_at
- updated_at

### ElectionCandidate

Purpose:
Represents a candidate contesting a particular constituency.

Fields:

- id
- election
- candidate
- election_constituency
- political_party, nullable
- electoral_symbol
- nomination_identifier
- nomination_status
- assigned_candidate_number
- created_at
- updated_at

Constraints:

- Election + nomination_identifier must be unique.
- Election + constituency + candidate must be unique.
- Candidate can contest multiple constituencies.
- Symbol must be assigned.
- Independent candidacy has a null political_party.
- Candidate and constituency must belong to the same election.

The exact uniqueness rules must be aligned with official
ECP nomination identifiers and nomination rules.

## 8. Polling application

### PollingStation

Purpose:
Permanent physical location.

Fields:

- id
- station_code
- location_name
- province
- city
- address
- latitude, nullable
- longitude, nullable
- is_active
- created_at
- updated_at

### ElectionPollingStation

Purpose:
Election-specific operational station configuration.

Fields:

- id
- election
- polling_station
- station_status
- operational_reference
- created_at
- updated_at

Unique constraint:

    election + polling_station

### PollingStationConstituency

Purpose:
Defines the constituency served by a polling station.

Fields:

- id
- election_polling_station
- election_constituency
- assembly_type
- created_at
- updated_at

Constraints:

- Assembly type must match constituency assembly type.
- Election must match on all relationships.
- Unique station + constituency relationship.

### PollingStationSerialRange

Purpose:
Defines applicable serial-number ranges.

Fields:

- id
- election
- polling_station_constituency
- block_code
- serial_start
- serial_end
- created_at
- updated_at

Constraints:

- serial_start must be positive.
- serial_end must be greater than or equal to serial_start.
- No prohibited overlapping ranges in the same allocation scope.

### VoterPollingAssignment

Purpose:
Stores the final election-specific station assignment.

Fields:

- id
- election_voter_eligibility
- election_polling_station
- na_constituency_assignment
- pa_constituency_assignment
- allocation_source
- allocation_version
- created_at
- updated_at

Unique constraint:

    election_voter_eligibility

## 9. Ballots application

The final ballot schema must be designed together
with the independently reviewed anonymity protocol.

### BallotStyle

Purpose:
Defines the ballot configuration for a constituency.

Fields:

- id
- election
- election_constituency
- assembly_type
- configuration_version
- status
- created_at
- updated_at

### BallotStyleCandidate

Purpose:
Defines candidate options available on a ballot style.

Fields:

- id
- ballot_style
- election_candidate
- display_order
- created_at

Unique constraint:

    ballot_style + election_candidate

### BallotIssuance

Purpose:
Represents the authorization and issuance protocol.

Fields must be designed so that issuance cannot expose
the voter's candidate selections.

### AnonymousBallot

Purpose:
Stores accepted immutable anonymous ballot contents verified via RSA blind signatures (`ADR-012`).

Fields:

- id (UUID)
- election (FK to `elections.Election`)
- ballot_style (FK to `ballots.BallotStyle`)
- assembly_type (`NA` | `PA`)
- election_candidate (FK to `candidates.ElectionCandidate`)
- token_hash (unique SHA-256 of unblinded random ballot token)
- blind_signature (verified RSA signature over token)
- cast_at (DateTime)

Requirements:

- **Zero** foreign keys to `Voter`, `NadraCitizen`, `VoterSession`, `VotingParticipation`, or `AdministrativeUser` (`created_by` MUST NOT exist here).
- Immutable after acceptance (no update or delete).
- Unique `token_hash` prevents ballot replay/double casting.
- Validated against active `OPEN` election window, `BallotStyle`, and eligible `ElectionCandidate`.

### BallotBox / BallotBoxConfiguration

If the physical/logical ballot-box concept is retained,
it must be scoped to:

- Election.
- Polling station.
- Constituency.
- Assembly type.

The actual vote records must not be stored as a mutable
JSON tally.

## 10. Results application

### CandidateTally

Purpose:
Stores derived tally snapshots.

Fields:

- id
- election
- election_constituency
- election_candidate
- votes_count
- tally_version
- calculated_at
- verification_status

These are derived records, not the authoritative votes.

### ConstituencyResult

Fields:

- id
- election
- election_constituency
- total_ballots_received
- total_valid_votes
- total_rejected_votes
- reconciliation_status
- certified_at
- created_at
- updated_at

### ResultAudit

Records tally calculations, reconciliation and certification.

## 11. Imports application

### DataImport

Fields:

- id
- import_type
- election
- original_filename
- stored_file_reference
- file_checksum
- uploaded_by
- status
- total_rows
- valid_rows
- invalid_rows
- duplicate_rows
- started_at
- completed_at
- created_at

### ImportRowError

Fields:

- id
- data_import
- row_number
- field_name
- error_code
- error_message
- sanitized_row_reference
- created_at

### ImportBatch

Fields:

- id
- data_import
- batch_number
- status
- processed_rows
- created_at
- completed_at

## 12. Audit application

### AuditEvent

Fields:

- id
- actor_type
- actor_identifier
- action
- resource_type
- resource_identifier
- occurred_at
- correlation_id
- reason
- metadata
- integrity_reference

Audit records must be append-only through application
permissions and database controls.

Sensitive voter information must not be copied into
unrestricted audit metadata.

## 13. Model lifecycle

Ordinary business entities:

- created_at
- updated_at

Soft-deletable configuration entities, where justified:

- deleted_at
- deleted_by

Historical electoral entities:

- Preserve records.
- Use status transitions.
- Preserve previous versions.
- Record who changed them and why.

Votes:

- Immutable.
- No normal update.
- No soft deletion.
- No normal hard deletion.

Audit events:

- Append-only.
- No normal update.
- No normal deletion.

## 14. Critical database invariants

1. One `NadraCitizen` identity per CNIC (`cnic_lookup_hash`).
2. One `Voter` record per `(election, citizen)`.
3. One `BiometricCredential` per `credential_id` attached to permanent `NadraCitizen`.
4. One NA assignment and one PA assignment per election `Voter`.
5. One participation authorization (`VotingParticipation`) per `(election, voter, assembly_type)`.
6. At most one `OPEN` election at a time (PostgreSQL constraint).
7. Strict blocking NA vs sum(PA) eligible voter count reconciliation before leaving `DRAFT`.
8. One candidate nomination per valid nomination scope.
9. One block mapping per block code per election.
10. No overlapping serial ranges in the same allocation scope.
11. Unique `token_hash` on `AnonymousBallot`; zero foreign keys to `Voter`, `NadraCitizen`, or `AdministrativeUser`.
12. No mutation or deletion of accepted ballots, voters, citizens, or elections.
13. No configuration mutation after freeze without a formally authorized amendment process.