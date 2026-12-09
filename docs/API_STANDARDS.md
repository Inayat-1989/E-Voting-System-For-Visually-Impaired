# REST API Standards

## 1. API architecture

The backend exposes REST APIs using Django REST Framework.

No server-rendered application pages are required.

Base URL:

    /api/v1/

The API must be independent of the frontend technology.

## 2. API design principles

- Resource-oriented endpoints.
- Consistent naming.
- Explicit HTTP methods.
- Serializer-based validation.
- Permission enforcement.
- Pagination.
- Filtering.
- Search.
- Ordering.
- Versioning.
- Standard error responses.
- OpenAPI documentation.

Use plural resource names.

Examples:

    /api/v1/elections/
    /api/v1/voters/
    /api/v1/constituencies/
    /api/v1/candidates/
    /api/v1/polling-stations/

## 3. Application API organization

Each Django application should own its API routes.

Example:

    apps/
      elections/
        api/
          serializers/
          views/
          urls.py

Do not place all serializers and views inside one
global application.

## 4. API endpoint categories

### Authentication

    POST /api/v1/auth/admin/login/
    POST /api/v1/auth/admin/logout/
    POST /api/v1/auth/voter/authenticate/
    POST /api/v1/auth/voter/session/refresh/
    POST /api/v1/auth/voter/session/revoke/

Biometric authentication endpoints must use the
approved biometric verification protocol.

Do not accept raw fingerprint templates through
ordinary public API endpoints.

### Elections

    GET    /api/v1/elections/
    POST   /api/v1/elections/
    GET    /api/v1/elections/{id}/
    PATCH  /api/v1/elections/{id}/
    POST   /api/v1/elections/{id}/approve/
    POST   /api/v1/elections/{id}/schedule/
    POST   /api/v1/elections/{id}/open/
    POST   /api/v1/elections/{id}/suspend/
    POST   /api/v1/elections/{id}/close/
    POST   /api/v1/elections/{id}/cancel/

State transitions must use explicit action endpoints.

Do not allow clients to modify election status through
an ordinary unrestricted PATCH request.

### Constituencies

    GET  /api/v1/constituencies/
    POST /api/v1/constituencies/
    GET  /api/v1/constituencies/{id}/
    GET  /api/v1/elections/{id}/constituencies/

### Block mappings

    GET  /api/v1/elections/{id}/block-mappings/
    POST /api/v1/elections/{id}/block-mappings/

### Candidates

    GET  /api/v1/candidates/
    GET  /api/v1/elections/{id}/candidates/
    GET  /api/v1/elections/{id}/constituencies/{id}/candidates/

### Polling stations

    GET  /api/v1/polling-stations/
    GET  /api/v1/elections/{id}/polling-stations/
    GET  /api/v1/polling-stations/{id}/assignments/

### Imports

    POST /api/v1/imports/
    GET  /api/v1/imports/
    GET  /api/v1/imports/{id}/
    GET  /api/v1/imports/{id}/report/
    POST /api/v1/imports/{id}/validate/
    POST /api/v1/imports/{id}/approve/
    POST /api/v1/imports/{id}/promote/

### Voting

Voting endpoints must be designed around the approved
anonymous ballot protocol.

Possible resource categories:

    POST /api/v1/voting/authorizations/
    POST /api/v1/voting/ballots/
    GET  /api/v1/voting/status/

Do not create an endpoint that exposes a voter's
selected candidates through their identity record.

### Results

    GET /api/v1/elections/{id}/results/
    GET /api/v1/elections/{id}/constituencies/{id}/results/

Uncertified and certified results must have distinct
authorization and publication policies.

## 5. Serializers

Use serializers for:

- Input validation.
- Output representation.
- Field-level validation.
- Cross-field validation.

Business workflows must live in services.

Do not place complex multi-model writes inside
serializer create() or update() methods.

## 6. Views

Views should:

1. Authenticate the request.
2. Check permissions.
3. Validate request input.
4. Invoke the appropriate service.
5. Return a standardized response.

Views must remain thin.

## 7. Pagination

Use DRF pagination.

Recommended defaults:

- Page size: 25.
- Maximum page size: 100.
- Configurable per endpoint.

For large or frequently changing datasets, use cursor
pagination where appropriate.

Do not use unbounded list endpoints.

## 8. Filtering and search

Use django-filter.

Examples:

- Election status.
- Assembly type.
- Constituency.
- Province.
- City.
- Polling station.
- Candidate.
- Import status.

Sensitive voter information must not be searchable
by unauthorized users.

## 9. API documentation

Use drf-spectacular.

Expose:

    /api/schema/
    /api/docs/
    /api/redoc/

Production access to interactive documentation may
be restricted.

## 10. Error response convention

Use a consistent error structure.

Example:

    {
      "success": false,
      "error": {
        "code": "ELECTION_NOT_OPEN",
        "message": "Voting is not currently permitted.",
        "details": {}
      }
    }

Validation errors should identify relevant fields.

Never expose:

- Stack traces.
- SQL queries.
- Password information.
- Biometric information.
- Internal secrets.
- Sensitive voter records.

## 11. HTTP status codes

Use appropriate status codes:

- 200 OK
- 201 Created
- 202 Accepted
- 204 No Content
- 400 Bad Request
- 401 Unauthorized
- 403 Forbidden
- 404 Not Found
- 409 Conflict
- 422 Unprocessable Content, where adopted
- 429 Too Many Requests
- 500 Internal Server Error
- 503 Service Unavailable

## 12. Idempotency

Critical state-changing operations must support
appropriate idempotency controls.

Especially:

- Ballot submission.
- Participation authorization.
- Import promotion.
- Election transitions.
- Result certification.

Idempotency keys must be scoped to the authenticated
operation and safely stored.

A retry must not create another accepted ballot.

## 13. API security

- HTTPS.
- Authentication.
- Object-level permissions.
- Rate limiting.
- CORS allowlists.
- Input validation.
- Request-size limits.
- Audit logging.
- Sensitive-data minimization.

## 14. API tests

Every endpoint must have tests for:

- Successful requests.
- Invalid input.
- Unauthorized access.
- Forbidden access.
- Missing resources.
- Duplicate operations.
- Concurrent requests where applicable.
- Unexpected service failures.