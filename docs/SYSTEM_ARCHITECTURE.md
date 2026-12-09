# System Architecture

## 1. Architectural style

The project will use a modular monolith architecture.

Django will host multiple domain-oriented applications
inside one deployable backend.

We will not introduce microservices during the initial phase.

Reasons:

- Easier ACID transactions.
- Simpler deployment.
- Lower operational complexity.
- Easier domain consistency.
- Clear application boundaries.
- Future service extraction remains possible.

## 2. High-level architecture

    Frontend Applications
            |
            v
    HTTPS / Reverse Proxy
            |
            v
    Django REST Framework
            |
            v
    Application / Domain Services
            |
            +----------------------+
            |          |           |
            v          v           v
       PostgreSQL    Redis       Object Storage
            |          |
            |          v
            |       Celery Workers
            |
            v
       Persistent Records

Supporting infrastructure:

- Monitoring.
- Centralized logging.
- Error reporting.
- Backup system.
- CI/CD.
- Secret management.

## 3. Proposed Django applications

### 3.1 accounts

Responsibilities:

- Custom administrative user model.
- Authentication.
- Sessions.
- Tokens, if required.
- Role and permission management.
- Authentication event history.
- Session revocation.

Voter identity should not be merged into the administrative
user model.

### 3.2 voters

Responsibilities:

- Voter identity.
- Electoral-roll records.
- Voter status.
- Biometric credential references.
- Election eligibility.
- Voter allocation.
- Voter authentication workflows.

### 3.3 elections

Responsibilities:

- Election records.
- Election lifecycle.
- Scheduling.
- Approval.
- Configuration freeze.
- Election state transitions.
- Election-specific configuration.

### 3.4 constituencies

Responsibilities:

- Constituency identity.
- Assembly types.
- Block codes.
- Election-specific block mappings.
- Electoral geography.
- Constituency reconciliation.

### 3.5 candidates

Responsibilities:

- Candidate identity.
- Political parties.
- Electoral symbols.
- Election-specific nominations.
- Candidate/constituency assignments.
- Nomination status.

### 3.6 polling

Responsibilities:

- Polling-station identity.
- Election-specific station configuration.
- Polling-station constituency assignments.
- Serial-number allocations.
- Voter-to-station assignments.
- Polling-station operational status.

### 3.7 ballots

Responsibilities:

- Ballot definitions.
- Ballot styles.
- Candidate options.
- Ballot issuance protocol.
- Vote submission.
- Duplicate-vote prevention.
- Immutable accepted ballot records.

The ballot secrecy protocol must be independently reviewed.

### 3.8 results

Responsibilities:

- Candidate tallies.
- Ballot reconciliation.
- Constituency results.
- Election results.
- Result verification.
- Certification workflow.
- Result publication.

### 3.9 imports

Responsibilities:

- CSV upload metadata.
- Source-file storage.
- Import jobs.
- File validation.
- Row-level validation.
- Staging records.
- Duplicate detection.
- Import reports.
- Atomic promotion.

### 3.10 audit

Responsibilities:

- Administrative audit events.
- Authentication events.
- Election configuration changes.
- Import events.
- Security events.
- Operational events.
- Audit integrity verification.

### 3.11 common

Responsibilities:

- Shared abstract models.
- Common enums.
- Shared exceptions.
- Utility functions.
- Common validators.
- Pagination classes.
- API response utilities.
- Shared permissions where appropriate.

The common application must not become a place for
unrelated business logic.

## 4. Suggested project structure

    e_voting_backend/
    |
    |-- config/
    |   |-- settings/
    |   |   |-- base.py
    |   |   |-- development.py
    |   |   |-- testing.py
    |   |   |-- production.py
    |   |
    |   |-- urls.py
    |   |-- asgi.py
    |   |-- wsgi.py
    |   |-- celery.py
    |
    |-- apps/
    |   |-- accounts/
    |   |   |-- models/
    |   |   |-- services/
    |   |   |-- selectors/
    |   |   |-- api/
    |   |   |   |-- serializers/
    |   |   |   |-- views/
    |   |   |   |-- urls.py
    |   |   |-- permissions.py
    |   |   |-- admin.py
    |   |   |-- tests/
    |   |
    |   |-- voters/
    |   |-- elections/
    |   |-- constituencies/
    |   |-- candidates/
    |   |-- polling/
    |   |-- ballots/
    |   |-- results/
    |   |-- imports/
    |   |-- audit/
    |   |-- common/
    |
    |-- tests/
    |   |-- integration/
    |   |-- security/
    |   |-- performance/
    |
    |-- docs/
    |
    |-- scripts/
    |
    |-- docker/
    |
    |-- manage.py
    |-- pyproject.toml
    |-- uv.lock
    |-- Dockerfile
    |-- compose.yaml
    |-- .env.example
    |-- .dockerignore
    |-- .gitignore
    |-- README.md

Each application should use the same internal conventions
where those conventions make sense.

Not every application needs every directory.

## 5. Internal application architecture

Use the following separation:

### Models

Database structure and database-level invariants.

### Services

Business operations and state-changing workflows.

Examples:

- Create election.
- Approve election.
- Import electoral roll.
- Allocate polling stations.
- Issue voting authorization.
- Submit ballot.
- Close election.
- Generate results.

### Selectors

Reusable read/query operations.

Examples:

- Retrieve eligible voters.
- Retrieve election candidates.
- Retrieve polling-station assignments.
- Retrieve election results.

### Serializers

API input validation and output representation.

Serializers must not become the location for complex
business workflows.

### Views

HTTP request handling, authentication and response handling.

Views should remain thin.

### Permissions

Role-based and object-level access controls.

### Tasks

Background processing using Celery.

Examples:

- CSV processing.
- Large reconciliation jobs.
- Report generation.
- Notifications.
- Scheduled election lifecycle checks.

## 6. Architectural rules

1. Views must not directly implement complex business logic.
2. Serializers must not directly perform multi-model workflows.
3. Services must enforce domain rules.
4. Database constraints must enforce critical invariants.
5. Critical state changes must use transactions.
6. All sensitive operations must be auditable.
7. External storage operations must be coordinated with
   database transactions.
8. Background jobs must be idempotent.
9. Applications must communicate through clear domain
   interfaces.
10. Circular imports must be avoided.

## 7. API versioning

Initial API prefix:

    /api/v1/

Future breaking API changes should use a new version.

OpenAPI documentation will be generated using drf-spectacular.

## 8. Database

PostgreSQL is the primary database.

SQLite must not be used for production or concurrency testing.

Use:

- Foreign keys.
- Unique constraints.
- Check constraints.
- Partial unique indexes.
- Appropriate indexes.
- Transactions.
- Row-level locks where necessary.

## 9. Cache and background processing

Redis is used for:

- Cache.
- Celery broker.
- Optional transient coordination.

Redis is not the authoritative source for vote eligibility,
duplicate-vote prevention or ballot acceptance.

PostgreSQL remains authoritative.

## 10. Future extensibility

Future integrations may include:

- AI-assisted accessibility.
- Advanced analytics.
- Fraud/anomaly detection.
- Additional biometric providers.
- External electoral systems.
- Mobile frontend applications.

These must integrate through explicit interfaces and
permission-controlled services.

AI must never autonomously modify election results,
eligibility records or accepted ballots.