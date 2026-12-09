# Election Lifecycle and Voting Rules

## 1. Election concept

One Election represents one election cycle.

An election may include:

- National Assembly voting.
- Provincial Assembly voting.

The election configuration is shared, but NA and PA ballot
operations remain independent.

## 2. Election lifecycle

Supported states:

DRAFT
SCHEDULED
OPEN
SUSPENDED
CLOSED
TALLYING
CERTIFIED
CANCELLED

### DRAFT

- Election can be created.
- Constituencies can be configured.
- Block mappings can be imported.
- Candidates can be assigned.
- Polling stations can be configured.
- Electoral rolls can be imported.
- Validation can be performed.

### SCHEDULED

- Election configuration is approved.
- Required data checks have passed.
- Configuration is frozen.
- Voting schedule is published.

### OPEN

- Voting is permitted.
- Eligibility is checked.
- Authentication is performed.
- Ballot issuance and casting protocols operate.
- Election configuration cannot be silently modified.

### SUSPENDED

- Voting is temporarily stopped.
- Existing accepted ballots remain immutable.
- Resume or cancellation requires authorization and audit.

### CLOSED

- New votes are rejected.
- Accepted ballots remain preserved.
- Participation and ballot reconciliation begins.

### TALLYING

- Ballots are counted.
- Candidate totals are calculated.
- Reconciliation checks are executed.
- Results are prepared.

### CERTIFIED

- Results have completed the required approval process.
- Result records are preserved.

### CANCELLED

- Election is cancelled through an authorized process.
- All associated records remain preserved.
- Cancellation reason is recorded.

## 3. Election scheduling

Requirements:

- Store timestamps in UTC.
- Store the official election timezone.
- Enforce start time before end time.
- Default election duration is one day, subject to the
  officially configured schedule.
- Election creation must be at least 24 hours before
  scheduled opening.
- Do not assume that the creation time is the opening time.
- Enforce the one-election-at-a-time rule at database level.

The 24-hour rule must be evaluated against the official
schedule and configured timezone.

## 4. Election configuration freeze

Configuration must be editable in DRAFT.

Before moving to SCHEDULED, validate:

- Constituencies.
- Candidate nominations.
- Electoral symbols.
- Block mappings.
- Voter electoral-roll records.
- Registered voter counts.
- Polling stations.
- Polling-station assignments.
- Ballot styles.
- Candidate ballot options.
- Required approvals.

After freeze:

- No silent candidate changes.
- No silent constituency changes.
- No silent block mapping changes.
- No silent polling-station changes.
- No silent eligibility changes.

A necessary amendment must create a new configuration
version and an audit event, subject to the election
authority's approved rules.

During OPEN, configuration changes must be prohibited
unless a formally approved emergency procedure permits
a narrowly scoped operational change.

## 5. Single active election

The business rule is that two elections cannot operate
simultaneously.

This must be enforced through PostgreSQL constraints.

Do not rely exclusively on:

    if Election.objects.filter(status="OPEN").exists():

Application validation is not sufficient under concurrent
requests.

## 6. NA and PA voting

A voter may have two independent participation records:

- NATIONAL
- PROVINCIAL

A successful NA vote must not automatically mark the
PA participation as completed.

A successful PA vote must not automatically mark the
NA participation as completed.

The system must support partial participation.

Example:

A voter casts an NA ballot but leaves without casting
a PA ballot.

The voter must not be allowed to cast another NA ballot,
but may remain eligible for the PA ballot if the
official voting procedure permits it.

## 7. Eligibility verification

Before authorizing a ballot, validate:

1. Election is OPEN.
2. Voter identity is authenticated.
3. Voter is eligible for this election.
4. Voter is assigned to the relevant constituency.
5. Voter is assigned to the relevant polling station.
6. Assembly type matches the ballot.
7. The participation authorization is not already consumed.
8. The ballot style is valid.
9. Candidate options are valid.
10. The request is not a replay or duplicate submission.

## 8. Voting transaction

Critical operations must use database transactions.

Use:

- transaction.atomic()
- Database unique constraints.
- Row-level locks where required.
- Idempotency keys.
- Explicit state transitions.

A successful response must only be returned after the
database transaction commits.

Redis must not be the ultimate authority for whether
a voter has voted.

## 9. Ballot secrecy

Voter authentication and anonymous ballot submission
must be separate security boundaries.

The system must not create a conventional mapping from
a voter identity to candidate selections.

The protocol must protect against:

- Replay.
- Double voting.
- Ballot substitution.
- Ballot deletion.
- Unauthorized ballot inspection.
- Administrative association of identity and vote choice.

A complete cryptographic protocol is required.

A simple Django transaction alone does not provide
cryptographic ballot secrecy.

## 10. Polling-station ballot handling

A polling station may serve the applicable NA and PA
constituencies.

Ballot configuration must be scoped by:

- Election.
- Polling station.
- Constituency.
- Assembly type.

Only the relevant candidates should appear on each ballot.

## 11. Election closing

The system must reject votes after the official closing time.

A Celery task may perform operational state transitions,
but security must not depend on the task running.

Every vote-casting operation must independently verify
the election time window and status.

## 12. Results

Results must be calculated from immutable accepted ballots.

Reconciliation must compare:

- Eligible electorate.
- Authorized participation.
- Accepted ballots.
- Invalid or rejected submissions.
- Candidate tallies.
- Constituency totals.

NA and PA results must be calculated separately.

## 13. Historical preservation

Completed and cancelled elections must remain available
for authorized historical review.

Historical records must preserve:

- Election configuration.
- Constituencies.
- Block mappings.
- Candidate nominations.
- Polling-station configurations.
- Electoral-roll versions.
- Ballot definitions.
- Accepted ballots.
- Results.
- Audit events.

A future election must never overwrite the historical
configuration of an earlier election.