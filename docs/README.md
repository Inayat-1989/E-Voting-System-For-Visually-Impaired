# E-Voting System — Project Documentation

## 1. Project

E-Voting System for Visually Impaired Voters.

This project aims to develop a secure, accessible, API-first electronic
voting backend that supports National Assembly (NA) and Provincial
Assembly (PA) elections.

The backend will be developed using Django and Django REST Framework.

The project will initially operate using electoral data supplied as
CSV files. Direct integration with NADRA or ECP external systems is
not part of the initial implementation.

## 2. Documentation structure

| File | Responsibility |
|------|----------------|
| PROJECT_CONTEXT.md | Product requirements and business domain |
| SYSTEM_ARCHITECTURE.md | Application architecture |
| DATABASE_DESIGN.md | Database models and relationships |
| ELECTION_LIFECYCLE.md | Election states and voting lifecycle |
| SECURITY_ARCHITECTURE.md | Authentication and security |
| DATA_IMPORTS.md | CSV ingestion and validation |
| API_STANDARDS.md | REST API conventions |
| INFRASTRUCTURE_AND_DEPENDENCIES.md | Technology and deployment |
| TESTING_AND_QUALITY.md | Testing and quality requirements |
| IMPLEMENTATION_ROADMAP.md | Development sequence |
| ARCHITECTURE_DECISIONS.md | Architectural decisions and open questions |

## 3. Architectural direction

The target architecture is:

- Django
- Django REST Framework
- PostgreSQL
- Redis
- Celery
- Docker
- Gunicorn
- Nginx or managed reverse proxy
- S3-compatible object storage
- OpenAPI documentation
- Automated testing and CI/CD

The backend will be a modular monolith.

Microservices are not required for the initial implementation.

## 4. Existing project

The original project contains:

- accounts/
- ecp_admin/
- voting_app/
- app.py

The first three are Django applications.

The app.py file contains a separate Flask prototype and is
not part of the target Django architecture.

The existing project is a reference implementation only.
Its models, views, forms, templates and business logic will be
reviewed and redesigned where necessary.

## 5. Important system principles

1. Historical elections must be preserved.
2. Election configurations must be versioned and frozen.
3. Voter identity must be separated from ballot choices.
4. NA and PA votes must be independent.
5. Vote records must be immutable.
6. Duplicate voting must be prevented at database level.
7. CSV imports must be validated before production records are changed.
8. Critical operations must be transactional.
9. All sensitive administrative actions must be auditable.
10. Biometric information must receive specialized protection.
11. The system must support accessible voting workflows.
12. Production deployment must include monitoring, backups and recovery.

## 6. Development rule

Database design and domain services must be finalized before
converting the old Django views into REST API endpoints.

No legacy implementation should be carried forward merely
because it already exists.