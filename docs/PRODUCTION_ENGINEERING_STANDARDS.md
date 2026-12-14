# Production Engineering Standards & Layered Architecture (`ADR-023`)

> **Binding Engineering Contract** for every backend module, API endpoint, background task, and Admin Portal screen across Sprints 2–7.
> Referenced by `AGENTS.md`, `PROJECT_MASTER_CONTEXT.md`, `AGREED_DECISIONS.md`, and `SPRINT_TASKS_AND_QA.md`.

---

## 1. Strict Layered Architecture (Every Domain App)

Every Django domain app (`accounts`, `elections`, `constituencies`, `candidates`, `polling`, `voters`, `imports`, `voting`, `ballots`, `results`, `audit`, `ai_assistant`) **MUST** separate responsibilities cleanly into dedicated layers—never put complex business logic, raw queries, or external I/O inside DRF views or serializers:

| File / Layer | Responsibility | Forbidden Inside This Layer |
|---|---|---|
| `models.py` | Relational schema, DB constraints (`UniqueConstraint`, `CheckConstraint`, `ExclusionConstraint`), indexes, lightweight model invariants/properties (`NonDeletableModel`, `ImmutableModel`, `AuditTrackedModel`) | HTTP/request logic, external network calls, multi-model orchestration |
| `selectors.py` | Read-only database queries, `select_related`/`prefetch_related` optimization, PostgreSQL `Count`/`Sum`/`TruncHour` chart aggregations, filter helpers | Mutating database state (`save`/`create`/`update`) |
| `services.py` | Authoritative business logic, state machines, atomic multi-step mutations (`transaction.atomic()`, `select_for_update()`), audit event emission, side-effect scheduling (`transaction.on_commit`) | DRF `Request`/`Response` objects, HTTP cookie/header manipulation |
| `serializers.py` | Strict input validation, separate **Read** vs **Create/Update** vs **Summary/Chart** serializers, bilingual TTS/accessibility fields | Direct external I/O, exposing password/PIN/token hashes |
| `views.py` | Thin HTTP adapters: deserialize -> check permissions -> delegate to `selectors`/`services` -> serialize response + `@extend_schema` OpenAPI tags | Raw ORM business rules, inline SQL, manual multi-step rollbacks |
| `urls.py` | Clean, versioned REST routing under `/api/v1/<app>/` using DRF routers and explicit paths | View definitions or business logic |
| `permissions.py` | Declarative 4-tier RBAC (`CREATOR_SUPERUSER`, `SUPER_ADMIN`, `ELECTION_MANAGER`, `VIEWER`) and immutability guards | Data mutations |
| `tasks.py` | Idempotent Celery tasks (CSV validation/promotion, async notifications) with bounded retries, exponential backoff, and graceful sync fallback | Authoritative vote-state storage in Redis/Celery |
| `utils.py` / `core/` | Pure stateless helpers (hashing, masking, validators, retry decorators, pagination, middleware, throttling) | App-specific business workflows |

---

## 2. Transactions, Atomic Commit/Rollback & Concurrency Safety

1. **All-or-Nothing Multi-Write Operations**: Every operation that mutates multiple tables (e.g., CSV promotion, election state transition + `ElectionEvent`, voter materialization + polling assignment, `VotingParticipation` lock + blind signature issuance, admin creation + audit log) MUST run inside `with transaction.atomic():` so partial failures roll back completely with zero corrupted state.
2. **Row-Level Locking (`select_for_update()`)**: Use `select_for_update()` inside `transaction.atomic()` for every race-prone workflow:
   - Admin OTP/PIN attempt tracking (`AdminOTPChallenge`)
   - Election opening/closing transitions (combined with PostgreSQL single-`OPEN` partial unique index)
   - Ballot token authorization (`VotingParticipation` lock to prevent double-voting)
   - CSV promotion into `NadraCitizen` / electoral tables
3. **Audit & Lockout Persistence Across Errors**: Never allow an expected security failure (`DomainError` for wrong OTP/PIN, bypass attempt, or lockout) raised inside `transaction.atomic()` to roll back failed-attempt counters, account lockouts, or `AuditEvent` logs. Commit security telemetry before raising the `DomainError` (or isolate it outside the rolled-back savepoint).
4. **`transaction.on_commit()` for Side Effects**: External side effects triggered by successful mutations (Celery task `.delay()`, outbound SMTP notifications, cache invalidation) must only run after the database transaction commits cleanly—never send notifications for rolled-back transactions.

---

## 3. Error Handling, Custom Exceptions, Retries & Fallbacks

1. **Structured Custom Exception Hierarchy (`core/exceptions.py`)**:
   - Every sensitive business/security failure raises a dedicated typed subclass of `DomainError` with optional structured `details` (e.g., remaining attempts, reconciliation discrepancies, conflicting serial ranges):
     - `DomainError` (`400`, `DOMAIN_ERROR`)
     - `AuthenticationError` (`401`, `AUTHENTICATION_FAILED`), `SessionExpiredError` (`401`, `SESSION_EXPIRED` / `VOTER_SESSION_EXPIRED`), `BiometricVerificationError` (`401`, `BIOMETRIC_VERIFICATION_FAILED`)
     - `AuthStageViolationError` (`403`, `OTP_VERIFICATION_REQUIRED`), `RolePrivilegeError` (`403`, `INSUFFICIENT_ROLE_PRIVILEGE` / `ROLE_PRIVILEGE_ESCALATION_DENIED`), `VoterIneligibleError` (`403`, `VOTER_INELIGIBLE`)
     - `ResourceNotFoundError` (`404`, `NOT_FOUND`)
     - `ImmutabilityViolationError` (`405`, `IMMUTABLE_RECORD` / `DELETE_FORBIDDEN`)
     - `ConflictError` (`409`, `RESOURCE_CONFLICT`), `ConcurrentOpenElectionError` (`409`, `CONCURRENT_OPEN_ELECTION`), `OverlappingSerialRangeError` (`409`, `OVERLAPPING_SERIAL_RANGE`)
     - `PreconditionFailedError` (`400`, `PRECONDITION_FAILED`), `ReconciliationMismatchError` (`400`, `RECONCILIATION_MISMATCH`), `ElectionFrozenError` (`400`, `ELECTION_FROZEN`), `ElectionTransitionError` (`400`, `INVALID_ELECTION_TRANSITION`)
     - `RateLimitExceededError` (`429`, `RATE_LIMIT_EXCEEDED`), `AccountLockedError` (`429`, `ACCOUNT_LOCKED`)
     - `ServiceUnavailableError` (`503`, `SERVICE_UNAVAILABLE`)
   - `custom_exception_handler` guarantees a uniform JSON envelope across **all** errors (DRF validation, Django `ValidationError`/`PermissionDenied`/`IntegrityError`, and unexpected `500`s without leaking internal stack traces):
     ```json
     {
       "error": {
         "code": "ERROR_CODE",
         "message": "Human-readable technical summary.",
         "accessible_message": "Plain-language TTS-friendly prompt.",
         "details": null,
         "request_id": "uuid-correlation-id"
       }
     }
     ```
2. **Request Correlation (`core/middleware.py`)**:
   - `RequestIDMiddleware` attaches `X-Request-ID` to every request/response and embeds `request_id` in error envelopes and structured server logs for instant debugging.
3. **Bounded Retries with Exponential Backoff & Fallbacks (`core/resilience.py`)**:
   - Transient external I/O (SMTP/Mailpit delivery, Redis, local Ollama / Gemini AI providers, transient DB deadlocks) MUST use `retry_on_transient_error` with bounded attempts, exponential backoff + jitter, and structured warning logs.
   - Defined fallbacks:
     - **Email OTP**: Retry SMTP/Mailpit -> raise clean `503 SERVICE_UNAVAILABLE` (`EMAIL_DELIVERY_UNAVAILABLE`) without leaving dangling stale challenges.
     - **Celery Async Tasks**: Sync dev fallback when broker is unavailable in local demo mode.
     - **AI Brain (`ADR-021`)**: `Gemini Flash -> Ollama qwen2.5 -> Deterministic Rule Fast-Path` (never hangs or blocks voting).
     - **STT/TTS (`ADR-021`)**: Browser Web Speech API primary + optional local `faster-whisper` / `Piper` fallback + 100% tactile corner/center keyboard fallback (`ADR-022`).

---

## 4. Production DRF Standards: Pagination, Search, Filtering, Ordering & Throttling

1. **Standard Pagination (`core/pagination.py` — `StandardResultsSetPagination`)**:
   - Enabled globally via `REST_FRAMEWORK["DEFAULT_PAGINATION_CLASS"]`.
   - Defaults to `page_size=25`, supports client `?page_size=N` capped strictly at `max_page_size=100` to prevent unbounded queries/DoS.
   - Always returns `{ count, total_pages, current_page, page_size, next, previous, results }` with accurate `drf-spectacular` schema.
2. **Search, Filtering & Ordering**:
   - Global backends: `DjangoFilterBackend`, `SearchFilter`, and `OrderingFilter`.
   - Every admin-facing list ViewSet MUST declare explicit `filterset_fields`, `search_fields`, and `ordering_fields`, and optimize queries with `select_related` / `prefetch_related`.
3. **Throttling & Caching (`core/throttling.py`)**:
   - Redis-backed `CACHES["default"]` in development/production (`LocMemCache` in isolated pytest runs).
   - Scoped rate throttles on sensitive endpoints (password login, OTP verify/resend, PIN verify, WebAuthn challenges, anonymous ballot casting, AI endpoints) in addition to DB-backed brute-force lockouts.
4. **Zero-Warning OpenAPI Contract**:
   - Every viewset/view MUST include `@extend_schema` tags, request/response serializers, and pass `python manage.py spectacular --file NUL --fail-on-warn`.

---

## 5. Rich Admin Portal UI, Interactive Graphs & Complete Management System

The Admin Portal (`frontend/`) MUST be a polished, production-grade Election Operations & Governance Console—not a bare placeholder:
1. **Complete Operational Workflows (Role-Aware 4-Tier UI)**:
   - 3-layer login wizard (Password -> Email OTP with resend countdown -> PIN) + self-service PIN change + active session manager/revoker.
   - Admin accounts console (`CREATOR_SUPERUSER` / `SUPER_ADMIN`): create/edit admins, update OTP email, reset PIN, unlock locked accounts, deactivate (never delete).
   - Electoral operations console (`ELECTION_MANAGER`+): election lifecycle manager (with visual NA-vs-PA reconciliation blocker diagnostics), CSV drag-and-drop upload with staged preview + `ImportRowError` table + permanent CSV archive checksum inspector, NADRA Citizen & per-election Voter explorer, Polling Station & Serial Range explorer, Candidate & Bilingual TTS previewer, and immutable Audit Trail explorer.
   - Read-only enforcement for `VIEWER` accounts (write buttons hidden/disabled in UI AND blocked by backend 403).
2. **Server-Aggregated Graphs & Visual Analytics**:
   - **Never** paginate raw ballots/voters to compute charts on the client. Every chart consumes a dedicated PostgreSQL-aggregated summary endpoint (e.g., `GET /api/v1/accounts/dashboard/summary/`, `GET /api/v1/results/elections/<id>/analytics/`, `GET /api/v1/imports/summary/`).
   - Required Admin Portal visuals:
     - **KPI Metric Cards**: Total eligible disabled citizens, election voters materialized, active/completed ballots, reconciliation status badge (`MATCHED` / `MISMATCH`), active admin sessions, locked accounts.
     - **Election Results & Turnout Charts**: NA vs PA candidate vote-share bar charts, constituency turnout comparisons, hourly voting velocity line/area chart, and `VotingParticipation` vs `AnonymousBallot` integrity reconciliation chart.
     - **Operations & Security Visuals**: CSV import success vs row-error breakdown, admin accounts by role distribution, and recent audit/security event timeline.
3. **UX Polish & Accessibility**:
   - Responsive high-contrast modern dashboard layout with loading skeletons, empty states, optimistic/clear toast notifications, confirmation modals for high-impact actions (like closing an election or resetting a PIN), and debounced search + paginated data tables with page-size selector (`10 / 25 / 50 / 100`).

---

## 6. URL Security, Direct-Link Resilience & Crash-Proof Routing

Every backend and frontend route MUST remain secure, predictable, and crash-free when accessed directly (via browser address bar, bookmark, deep link, `curl`, or malformed input):

1. **Zero Unintended Public Routes (Explicit Allow-List)**:
   - All app routers MUST use `SimpleRouter` (never `DefaultRouter`) to avoid exposing unguarded auto-generated `APIRootView` endpoints.
   - Only explicitly allow-listed routes may be public (`AllowAny`): `/`, `/api/`, `/api/v1/`, `/api/v1/health/`, `/api/schema/`, `/api/docs/`, `/api/v1/accounts/auth/login/*` (3-layer login), and designated voter pre-voting/WebAuthn/anonymous-ballot endpoints in Sprints 4–6.
   - Every other `/api/v1/*` route MUST enforce `AdminSessionAuthentication` (or `TimedVoterSessionMiddleware`) and return HTTP `401 Unauthorized` when unauthenticated—never `200` or `500`.
2. **Direct-Link Crash Protection (Zero `500`s & Zero Blank Pages)**:
   - **Backend Root & Unknown Paths**: `/`, `/api/`, and `/api/v1/` return a non-sensitive JSON `ServiceIndexView`. A global catch-all (`re_path(r"^(?!admin/|static/|media/).*$", ApiNotFoundView)`) + `JSONErrorResponseMiddleware` + Django `handler400`/`handler403`/`handler404`/`handler500` guarantee EVERY 4xx/5xx error outside `/admin/` (including `/health`, `/api/health`, malformed UUIDs, and unexpected `500`s) ALWAYS returns our uniform JSON error envelope with `request_id`—**even when `DEBUG=True`**—so the frontend never receives an HTML crash page. Valid routes missing only a trailing slash (e.g., `/api/v1/health`, `/api/docs`) cleanly `301`-redirect to their canonical trailing-slash path.
   - **Strict UUID Lookup Regex**: All UUID-keyed DRF ViewSets inherit `lookup_value_regex = UUID_LOOKUP_REGEX` so malformed IDs (e.g., `/api/v1/elections/not-a-uuid/`) cleanly return `404 NOT_FOUND` instead of database cast errors or `500`s.
   - **JSON-Only API Renderer**: `REST_FRAMEWORK["DEFAULT_RENDERER_CLASSES"] = ["rest_framework.renderers.JSONRenderer"]` ensures pasting any `/api/v1/*` URL directly into a browser (`Accept: text/html`) renders clean JSON instead of crashing or exposing DRF Browsable API forms (Swagger UI remains at `/api/docs/`).
   - **Security Headers**: Enforce `X-Request-ID`, `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy: same-origin`, `HttpOnly`/`SameSite=Lax` session cookies, and `Cache-Control: no-store` on all authentication endpoints.
   - **Frontend SPA Resilience**: Wrap the React app in an accessible `<ErrorBoundary>` and include a catch-all `<Route path="*" element={<NotFoundPage />} />` with clear recovery links so directly visiting any invalid frontend URL never produces a blank screen or runtime crash.

---

## 7. Mandatory Multi-Layer Testing Pyramid & Release Gate

No sprint may be marked `DONE`—and **no code may be pushed to `main`** without explicit user approval—until all five verification layers pass locally **and** against PostgreSQL 16 inside Docker:

1. **Unit Tests (`@pytest.mark.unit` / `tests/test_unit.py` + app unit tests)**:
   - Pure domain logic: validators (CNIC, PIN, CSV extension), HMAC determinism, email masking, bilingual EN+UR TTS prompt builder, role hierarchy checks, schedule/lead-time validators, serial range capacity, `execute_with_retry` backoff & fallback.
2. **Integration Tests (`@pytest.mark.integration` / `tests/test_integration.py`)**:
   - Full cross-app workflows across real database transactions: 3-layer Mailpit/email login -> admin RBAC management -> election creation -> NA/PA constituencies & block mappings -> bilingual candidate nominations -> polling stations & non-overlapping serial ranges -> strict NA/PA reconciliation -> schedule & freeze -> open -> close -> tally -> certify -> dashboard analytics & immutable audit trail.
3. **Security & Full-URL Audit Tests (`@pytest.mark.security` / `tests/test_url_security.py`)**:
   - Programmatically enumerates EVERY registered route in `config.urls` and verifies:
     - Zero unintended public endpoints (unauthenticated requests return `401`).
     - 4-tier RBAC matrix across every endpoint (`Anonymous`, `VIEWER`, `ELECTION_MANAGER`, `SUPER_ADMIN`, `CREATOR_SUPERUSER`).
     - Direct-link crash resilience: malformed UUIDs, missing UUIDs, unknown paths, malformed JSON, wrong HTTP methods, forged Bearer tokens, forged cookies, and `Accept: text/html` NEVER return `500`.
     - Immutability enforcement (`405 DELETE_FORBIDDEN` / `IMMUTABLE_RECORD`) and zero secret/hash leakage (`password`, `pin_hash`, `otp_hash`, `token_hash`, `cnic_lookup_hash`).
     - Security headers (`X-Request-ID`, `X-Content-Type-Options`, `X-Frame-Options`, `Cache-Control: no-store`).
4. **Regression Tests (`@pytest.mark.regression` / `tests/test_regression.py`)**:
   - Permanent guards against past and critical defects: `transaction.atomic()` never rolling back failed OTP/PIN attempt counters, lockouts, or bypass `AuditEvent` logs; `drf-spectacular` 0-warning OpenAPI contract; `StandardResultsSetPagination` `max_page_size=100` cap; PG single-`OPEN` election constraint; election freeze blocking child resource mutations; `SimpleRouter` blocking unguarded `api-root` exposure.
5. **Live Docker & Static Quality Gate**:
   - `ruff check .` (0 errors), `manage.py makemigrations --check --dry-run`, `manage.py spectacular --file /dev/null --fail-on-warn`, `pytest` against PostgreSQL 16, `npm run build` (`tsc -b && vite build`), and live HTTP probes against all running Docker endpoints (`/`, `/api/docs/`, `/api/v1/*`, Mailpit `:8025`, Frontend `:5173`).

---

## 8. 3-Tier Database Model Governance, Tamper-Evident Ballots & PostgreSQL Triggers (`ADR-024`)

All relational models follow three strict security tiers (never add `is_deleted` or actor columns indiscriminately to anonymous or voting-rights tables):

1. **Tier A — Strictly Immutable & Cryptographic (`AnonymousBallot`, `AuditEvent`, `ElectionEvent`)**:
   - Protected by **both** Django `ImmutableModel` **and** PostgreSQL `BEFORE UPDATE OR DELETE` triggers (conditional on `connection.vendor == "postgresql"` inside migrations so SQLite tests stay fast).
   - `AnonymousBallot` has **zero** voter/admin FKs and **zero** `updated_by`/`deleted_by` columns; instead it enforces `token_hash` (unique SHA-256), `blind_signature`, `recorded_by_service = "ANONYMOUS_BALLOT_GATEWAY"`, `receipt_hash`, SHA-256 hash chaining (`previous_ballot_hash`, `ballot_integrity_hash`), and minute-bucketed `cast_at`.
2. **Tier B — Protected Civil Rights & Election Core (`NadraCitizen`, `Voter`, `VoterPollingAssignment`, `Election`, `AdministrativeUser`, `BiometricCredential`, `VotingParticipation`)**:
   - Strictly `NonDeletableModel` (**no** `is_deleted` flag so voters/citizens/elections can never be suppressed or hidden).
   - Carry `created_at`, `created_by`, `updated_at`, `updated_by`, optimistic `version` counter, and explicit lifecycle actor/reason columns (`BiometricCredential.revoked_by`/`revocation_reason`, `AdministrativeUser.deactivated_at`/`deactivated_by`/`deactivation_reason`, `Election.cancelled_by`/`cancellation_reason`, `NadraCitizen.last_import`).
3. **Tier C — Soft-Archivable Setup & Master Entities (`Constituency`, `BlockCode`, `PoliticalParty`, `ElectoralSymbol`, `Candidate`, `PollingStation`, and `DRAFT`-only links)**:
   - Inherit `SoftDeletableAuditModel` (`is_deleted`, `deleted_at`, `deleted_by`, `deletion_reason`, `version`, plus `AuditTrackedModel` fields). Soft-archiving is blocked once linked to any frozen (`status != DRAFT`) election; `all_objects` retains complete forensic history.
