# Electoral Data Import Architecture

## 1. Objective

The initial project will receive electoral data through
administrative CSV uploads.

There will be no direct NADRA or ECP API integration.

CSV files are the initial data exchange mechanism.

## 2. Data sources

### NADRA-supplied voter data

Expected fields:

- CNIC
- Full Name
- Status
- Disabled
- Province
- City
- Block Code
- Serial Number

Example:

    CNIC,Full Name,Status,Disabled,Province,City,Block Code,Serial Number
    1000000000001,Inayat Ullah,Active,Yes,Balochistan,Quetta,1,1

### ECP-supplied data

Expected categories:

- Constituency list.
- Block-code constituency mapping.
- Candidate list.
- Political party list.
- Electoral symbol assignments.
- Polling-station list.
- Polling-station constituency mapping.
- Serial-number allocation information.

Actual CSV schemas must be defined using the official
sample files supplied to the project.

Do not assume that every source file will have
the same column names permanently.

## 3. Import architecture

Use a staged import workflow.

    Administrator Upload
            |
            v
    File Security Validation
            |
            v
    Source File Storage
            |
            v
    Import Job Creation
            |
            v
    CSV Parsing
            |
            v
    Header Validation
            |
            v
    Row Validation
            |
            v
    Staging Records
            |
            v
    Duplicate Detection
            |
            v
    Cross-File Validation
            |
            v
    Import Preview / Report
            |
            v
    Authorized Approval
            |
            v
    Atomic Promotion
            |
            v
    Audit Event

## 4. Import states

- UPLOADED
- VALIDATING
- VALIDATION_FAILED
- READY_FOR_REVIEW
- APPROVED
- PROCESSING
- COMPLETED
- PARTIALLY_COMPLETED
- FAILED
- CANCELLED

The exact states depend on whether the import
is all-or-nothing or supports controlled partial
acceptance.

## 5. Import types

Define explicit import types:

- VOTER_ROLL
- CONSTITUENCIES
- BLOCK_MAPPINGS
- CANDIDATES
- POLITICAL_PARTIES
- ELECTORAL_SYMBOLS
- POLLING_STATIONS
- POLLING_STATION_ALLOCATIONS

## 6. Source file preservation

For each import preserve:

- Original filename.
- Stored file reference.
- SHA-256 file checksum.
- Uploading administrator.
- Upload timestamp.
- Election reference.
- Import type.
- Import status.
- Validation report.
- Processing report.

The original uploaded file must remain available
for authorized audit and investigation according
to the retention policy.

## 7. CSV validation

### File-level validation

- Allowed file type.
- Maximum size.
- Expected encoding.
- Valid CSV structure.
- Expected header set.
- Maximum row count.
- No malformed quoting.
- No unexpected binary content.

### Row-level validation

- Required fields.
- CNIC format.
- Valid voter status.
- Valid disability value.
- Valid province.
- Valid city.
- Valid block code.
- Positive serial number.
- Valid candidate identifiers.
- Valid constituency identifiers.

### Relationship validation

- Every block mapping references existing constituencies.
- NA mapping references a NATIONAL constituency.
- PA mapping references a PROVINCIAL constituency.
- Every candidate references a valid constituency.
- Every polling-station assignment references a valid station.
- All election-specific references belong to the same election.

## 8. Duplicate detection

For voters:

- CNIC is the principal identity matching key.
- Duplicate CNIC rows must be detected.
- Existing voter updates must be controlled.
- Duplicate source rows must be reported.

For candidates:

- Use the source candidate identifier or nomination
  identifier where available.
- CNIC can assist identity matching.
- Do not use CNIC as the sole election-specific
  candidacy identifier.

For constituencies:

- Constituency code must be unique.

For block mappings:

- One mapping per block code per election.

For polling stations:

- Station identifier must be unique in its
  appropriate scope.

## 9. Voter import and eligibility

Voter identity import and election eligibility
generation must be distinct operations.

Workflow:

1. Parse voter CSV.
2. Validate source data.
3. Match voters using protected identity lookup.
4. Create or update voter identity records.
5. Preserve source electoral-roll information.
6. Resolve block-code mappings.
7. Resolve NA constituency.
8. Resolve PA constituency.
9. Resolve polling-station assignment.
10. Generate election-specific eligibility.
11. Calculate registered voter counts.
12. Generate reconciliation report.

## 10. Constituency reconciliation

Calculate registered voters for each constituency
from validated eligibility records.

For every NA constituency:

- Calculate NA registered voters directly.
- Calculate the total of associated PA populations.
- Compare both figures.
- Record discrepancies.
- Require investigation and approval.

Do not automatically force the NA total to equal
the sum of PA totals.

The source data may contain genuine discrepancies.

## 11. Polling-station validation

Validate:

- Station exists.
- Station is enabled for the election.
- Station serves the required constituency.
- Block code is valid.
- Serial number falls within the configured range.
- No prohibited overlapping allocation exists.
- Every eligible voter has the required assignment.

## 12. Import atomicity

For critical electoral datasets, use staged records.

Do not partially modify production records while
validation is still running.

Use database transactions for promotion.

For large files, process into staging tables or
staging models first.

The promotion process must have:

- Explicit approval.
- Idempotency.
- Transaction boundaries.
- Rollback strategy.
- Audit events.
- Reconciliation.

If promotion cannot complete safely, the previous
approved electoral dataset must remain intact.

## 13. Background processing

Use Celery for large imports.

Requirements:

- Idempotent jobs.
- Retry policy.
- Job status tracking.
- Failure reporting.
- Bounded batch size.
- Resource limits.
- Transaction-safe promotion.

Do not rely on Celery task delivery exactly once.

Design jobs to tolerate retries and duplicate execution.

## 14. Import security

Uploaded files are untrusted.

Requirements:

- File size restrictions.
- Secure object storage.
- Random storage keys.
- Restricted access.
- Malware scanning where appropriate.
- Formula injection protection in exported reports.
- No execution of uploaded content.
- No sensitive row data in ordinary application logs.

## 15. Import reporting

The administrator should be able to inspect:

- Total rows.
- Valid rows.
- Invalid rows.
- Duplicate rows.
- Inserted records.
- Updated records.
- Skipped records.
- Relationship errors.
- Reconciliation warnings.
- Processing duration.

Reports must support investigation without
exposing unnecessary personal information.

## 16. Versioning

Every approved electoral dataset must have an identifiable
version or import reference.

Historical election data must remain traceable to
the approved import version that produced it.

A new upload must not silently rewrite a frozen election.