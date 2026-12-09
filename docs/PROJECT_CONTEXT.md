# Project Context — E-Voting System

## 1. Project objective

Build a production-oriented electronic voting backend designed
primarily to support visually impaired voters.

The application will provide REST APIs consumed by an independently
developed frontend.

The backend must support:

- Voter identity management.
- Voter authentication.
- Fingerprint-based authentication integration.
- Election management.
- National Assembly elections.
- Provincial Assembly elections.
- Constituency management.
- Block-code constituency mapping.
- Candidate management.
- Political parties and electoral symbols.
- Polling-station management.
- Voter-to-polling-station allocation.
- NA and PA ballot handling.
- Vote casting.
- Results and reconciliation.
- CSV imports.
- Administrative operations.
- Audit trails.
- Accessible audio and TTS metadata.

The system must be extensible for future functionality,
including AI-assisted features.

## 2. Initial system scope

The initial election configuration contains:

- 5 National Assembly constituencies.
- 25 Provincial Assembly constituencies.

These are initial data values, not fixed architectural limits.

The application must support a variable number of NA and PA
constituencies in future elections.

## 3. Election structure

An Election represents one overall election cycle.

The same election can contain both:

- National Assembly election.
- Provincial Assembly election.

These are not separate independent election records.

A voter may be eligible to cast:

1. One NA vote.
2. One PA vote.

Each vote is associated with its respective constituency.

The NA and PA ballot decisions are independent.

## 4. Electoral geography

### 4.1 Constituencies

There are two assembly types:

- NATIONAL (NA)
- PROVINCIAL (PA)

Both use the same Constituency model.

Examples:

- NA-01
- NA-02
- PA-01
- PA-02

Constituency identifiers must be unique.

A constituency is a geographical electoral entity.

Its participation in a particular election must be represented
through an election-specific relationship.

### 4.2 Block codes

A block code is an electoral geographical identifier.

Each block code maps to:

- One NA constituency.
- One PA constituency.

The mapping is election-specific.

A block code can have different constituency assignments
in different elections if electoral boundaries change.

The historical mapping must never be overwritten.

### 4.3 Voter serial numbers

A voter has a serial number within the applicable electoral-roll
and block-code scope.

The serial number helps determine:

- The voter's PA constituency.
- The voter's polling-station allocation.
- The relevant serial-number range.

The serial number must be preserved as source data.

Polling-station allocation should be generated and validated
during electoral-roll processing rather than relying entirely
on calculations during vote casting.

The old implementation calculates a serial range in groups
of 100, for serial numbers between 1 and 500.

This is existing behavior, not a confirmed permanent business rule.

The actual serial-number allocation rules must be confirmed
against the official ECP data format.

## 5. Voter data

The initial voter data is supplied through CSV files.

Example:

    CNIC,Full Name,Status,Disabled,Province,City,Block Code,Serial Number
    1000000000001,Inayat Ullah,Active,Yes,Balochistan,Quetta,1,1

Expected information:

- CNIC
- Full name
- Status
- Disability status
- Province
- City
- Block code
- Serial number

The voter record represents a person's identity.

Election-specific eligibility and polling-station assignment
must be stored separately.

A voter must not be permanently tied to one election.

## 6. Voter authentication

The intended authentication mechanism includes fingerprint
authentication.

The voter model must not store a raw fingerprint image.

Biometric information must be handled through a protected
biometric credential architecture.

The exact storage mechanism depends on the approved fingerprint
template format and verification provider.

A conventional hash of a fingerprint is not suitable for
biometric matching.

The application must also support secure authentication sessions,
session expiry, revocation and device/session tracking.

## 7. Administrative users

Administrative users are separate from voter identities.

The future system will introduce a custom administrative user
model rather than treating ECP administrators as ordinary voters.

Administrative roles may include:

- System owner.
- Super administrator.
- Election administrator.
- Data import operator.
- Election auditor.
- Polling-station operator.
- Results officer.

Role permissions and separation of duties must be enforced.

An administrator must not automatically receive permission
to access or modify ballot choices.

## 8. Candidates

Candidates represent people who contest elections.

Candidate identity must be separated from election-specific
candidacy.

A candidate may:

- Contest an NA constituency.
- Contest a PA constituency.
- Contest multiple constituencies.
- Contest in different elections.

Candidate identity fields include:

- CNIC.
- Name.
- Province.
- City.

Election-specific candidacy includes:

- Election.
- Constituency.
- Political party.
- Electoral symbol.
- Nomination status.
- Candidate identifier assigned by the election authority.

The same candidate identity may have multiple election
candidacy records.

An independent candidate has no political-party association
but must still have an assigned electoral symbol.

## 9. Political parties and symbols

Political parties must be represented independently.

Electoral symbols require:

- Symbol title.
- Symbol description.
- Symbol image.
- Accessible description.
- Optional TTS/audio metadata.

The image should be stored in object storage or an appropriate
media-storage backend.

The database should store the file reference and metadata,
not binary image content.

Symbols must be associated with election-specific candidacies
when symbol assignments can change between elections.

## 10. Polling stations

A polling station represents a physical voting location.

Basic information includes:

- Station identifier.
- Location name.
- Province.
- City.
- Address/location details.

Election-specific station configuration must be stored separately.

Polling stations may serve multiple constituencies, subject
to the approved election configuration.

A voter must be assigned to the correct polling station
through validated election-specific allocation.

## 11. Ballots

Each relevant polling-station/constituency combination supports
the appropriate assembly ballot.

A voter may receive:

- NA ballot.
- PA ballot.

The ballot must contain only candidates contesting the voter's
corresponding constituency.

A vote must not be accepted for an unrelated constituency.

Ballot definitions, candidate options, issuance and submission
must be separate concepts.

## 12. Results

The original implementation stores candidate vote counts in
a JSON dictionary.

This must not be the authoritative vote-storage mechanism.

The authoritative vote records must be immutable and properly
constrained.

Results and candidate tallies must be generated from accepted
ballot records and reconciled against participation records.

## 13. Electoral data providers

### NADRA data

The application will receive voter data as CSV files.

There will be no direct NADRA API dependency in the initial
implementation.

### ECP data

The application will receive relevant election information
through uploaded CSV files, including:

- Candidate lists.
- Constituency information.
- Block-code constituency mappings.
- Polling-station information.
- Other approved election configuration data.

There will be no direct ECP API dependency in the initial
implementation.

The CSV import system must preserve source files, import
history and validation reports.

## 14. Accessibility requirements

The system is intended to support visually impaired voters.

Accessibility must be considered in API contracts and domain
design.

Requirements include:

- Screen-reader-compatible frontend workflows.
- Audio guidance.
- TTS descriptions of electoral symbols.
- Accessible candidate descriptions.
- Clear confirmation messages.
- Accessible authentication and recovery.
- Protection against accidental double submission.
- Accessible error responses.

## 15. Frontend separation

The backend will not render application templates.

The frontend will communicate with the backend through
versioned REST APIs.

Django templates, legacy forms and server-rendered views
will not be part of the target voter/admin application.

Django Admin may be retained temporarily as a restricted
operational tool, but it must not become the primary
administrative product interface.

## 16. Non-functional requirements

The system must prioritize:

- Integrity.
- Confidentiality.
- Availability.
- Auditability.
- Accessibility.
- Performance.
- Reliability.
- Maintainability.
- Historical traceability.
- Disaster recovery.
- Extensibility.

A production deployment for a legally binding election
requires independent security and election-integrity review.