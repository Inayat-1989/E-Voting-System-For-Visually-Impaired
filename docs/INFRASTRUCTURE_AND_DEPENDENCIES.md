# Infrastructure, Technology Stack and Dependencies

## 1. Technology stack

The project uses a Python/Django backend.

The target technology stack is:

| Component | Technology |
|-----------|------------|
| Language | Python |
| Backend | Django |
| REST API | Django REST Framework |
| Database | PostgreSQL |
| Database driver | psycopg |
| Filtering | django-filter |
| API documentation | drf-spectacular |
| Background processing | Celery |
| Cache | Redis |
| Task broker | Redis initially |
| Application server | Gunicorn |
| Reverse proxy | Nginx or managed ingress |
| Containerization | Docker |
| Local orchestration | Docker Compose |
| File storage | S3-compatible object storage |
| Testing | pytest |
| Django testing | pytest-django |
| API testing | DRF APIClient |
| Code formatting/linting | Ruff |
| Error monitoring | Sentry |
| Metrics | Prometheus-compatible monitoring |
| Logging | Structured JSON logging |
| CI/CD | GitHub Actions |

## 2. Core Python dependencies

The following packages are expected.

### Backend

- Django
- djangorestframework
- psycopg

### API

- django-filter
- drf-spectacular

### Background tasks

- celery
- redis

### Configuration

- django-environ or an equivalent environment
  configuration package

### Storage

- django-storages
- boto3

Use django-storages and boto3 only when S3-compatible
object storage is configured.

### Security and authentication

- A maintained MFA package, if required.
- A maintained authentication integration if
  external identity verification is introduced.

Authentication packages must be evaluated before adoption.

Do not install multiple overlapping authentication
frameworks without a specific requirement.

### Testing

- pytest
- pytest-django
- pytest-cov
- factory-boy
- freezegun

### Code quality

- ruff
- mypy, where static typing is adopted
- django-stubs, where appropriate

### Monitoring

- sentry-sdk

Additional infrastructure-specific monitoring
packages can be added during deployment design.

## 3. Dependency management

Use pyproject.toml as the project configuration file.

Use a lockfile for reproducible installations.

The lockfile must contain resolved dependency versions.

Do not use unbounded dependency versions in production.

All dependencies must be reviewed for:

- Maintenance status.
- Security advisories.
- Compatibility.
- License.
- Transitive dependencies.

Do not copy arbitrary package versions from old tutorials.

Select supported releases at implementation time,
then lock them.

## 4. Python configuration

Use separate settings:

    config/settings/base.py
    config/settings/development.py
    config/settings/testing.py
    config/settings/production.py

Common settings belong in base.py.

Environment-specific configuration must be isolated.

Never commit actual credentials.

## 5. PostgreSQL

PostgreSQL is mandatory for production.

Responsibilities:

- Persistent business records.
- Referential integrity.
- Unique constraints.
- Check constraints.
- Transactions.
- Row-level locking.
- Election scheduling constraints.
- Vote integrity.

Production database configuration must include:

- Private network access.
- Connection limits.
- Backup policy.
- Restore testing.
- Monitoring.
- Restricted database users.
- Encryption in transit.
- Encryption at rest where supported.

## 6. Redis

Redis supports:

- Celery task broker.
- Application cache.
- Transient coordination.
- Rate-limiting support where configured.

Redis is not authoritative for:

- Voter eligibility.
- Whether a vote has been consumed.
- Accepted ballots.
- Election results.

These must be persisted and enforced in PostgreSQL.

## 7. Celery

Use Celery for operations that do not need to block
an HTTP request.

Examples:

- CSV parsing.
- Import validation.
- Reconciliation.
- Report generation.
- Notifications.
- Scheduled maintenance.
- Non-critical lifecycle processing.

Voting authorization and ballot acceptance must not
depend on an asynchronous task completing later.

Tasks must be:

- Idempotent.
- Retry-safe.
- Observable.
- Bounded.
- Properly logged.

## 8. Object storage

Use S3-compatible object storage for:

- Electoral source CSV files.
- Electoral symbol images.
- Accessible audio assets.
- Generated reports.
- Other approved documents.

Do not store large files directly in ordinary
relational database fields.

Apply access control and retention policies.

## 9. Docker services

Initial Docker Compose services:

- api
- db
- redis
- celery_worker
- celery_beat

Optional local services:

- nginx
- object-storage emulator
- monitoring stack

Production services should use managed infrastructure
where appropriate.

Do not assume that Docker Compose itself provides
production high availability.

## 10. Environment variables

Create a .env.example containing placeholders.

### Application

    DJANGO_SETTINGS_MODULE=
    DJANGO_SECRET_KEY=
    DJANGO_DEBUG=
    DJANGO_ALLOWED_HOSTS=
    DJANGO_CSRF_TRUSTED_ORIGINS=

### Database

    DATABASE_URL=
    DB_NAME=
    DB_USER=
    DB_PASSWORD=
    DB_HOST=
    DB_PORT=

Use one clear database configuration convention.
Do not maintain conflicting DATABASE_URL and DB_*
values without a documented reason.

### Redis

    REDIS_URL=
    CELERY_BROKER_URL=
    CELERY_RESULT_BACKEND=

### Storage

    STORAGE_BACKEND=
    AWS_ACCESS_KEY_ID=
    AWS_SECRET_ACCESS_KEY=
    AWS_STORAGE_BUCKET_NAME=
    AWS_S3_REGION_NAME=
    AWS_S3_ENDPOINT_URL=

### Security

    SECURE_SSL_REDIRECT=
    SESSION_COOKIE_SECURE=
    CSRF_COOKIE_SECURE=

### Monitoring

    SENTRY_DSN=
    LOG_LEVEL=

### Timezone

    DEFAULT_TIME_ZONE=Asia/Karachi

Election records should also store their own
official timezone.

### Email, if required

    EMAIL_HOST=
    EMAIL_PORT=
    EMAIL_HOST_USER=
    EMAIL_HOST_PASSWORD=
    DEFAULT_FROM_EMAIL=

Do not add NADRA or ECP API credentials to the
initial environment configuration because direct
integration is not in scope.

## 11. Docker requirements

Use:

- Multi-stage Docker builds where appropriate.
- Non-root application user.
- Pinned base images.
- Minimal runtime image.
- Dependency lockfile.
- Health checks.
- Environment-based configuration.
- No embedded production secrets.

The Docker image should contain application code
and runtime dependencies only.

## 12. Production deployment

Production deployment must include:

- HTTPS.
- Managed or secured PostgreSQL.
- Redis.
- Background workers.
- Secure object storage.
- Centralized logs.
- Error monitoring.
- Automated backups.
- Restore procedures.
- CI/CD.
- Health checks.
- Network restrictions.

A single Docker host should not be treated as
a complete high-availability strategy.

## 13. Environments

Maintain separate environments:

### Development

Local development and test data.

### Testing

Automated tests and integration testing.

### Staging

Production-like deployment using synthetic or
appropriately protected test data.

### Production

Actual operational environment.

Never copy unrestricted production voter data
into developer laptops or public test environments.

## 14. Deployment platforms

The final provider has not been selected.

Evaluate deployment providers against:

- Data residency.
- Legal requirements.
- Database reliability.
- Encryption.
- Backup capabilities.
- Network isolation.
- Operational monitoring.
- Availability.
- Disaster recovery.
- Administrative access controls.

Do not choose a hosting platform solely because
it offers the easiest Docker deployment.