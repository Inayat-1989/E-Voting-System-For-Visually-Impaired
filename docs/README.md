# E-Voting System — Living Project Documentation

## 1. Project Overview

**E-Voting System for Visually Impaired Voters** (FYP 2026 — University of Management and Technology, Department of Software Engineering).

This system is a complete, 100% local, privacy-preserving, API-first electronic voting platform supporting independent National Assembly (NA) and Provincial Assembly (PA) ballots for visually impaired voters on standard laptop hardware with a built-in fingerprint sensor and headphones.

All core Sprints 1–8 (`EVOT-1`–`EVOT-94`, `F2-51`–`F2-89`, `ADR-011`–`ADR-024`) are complete and verified on live PostgreSQL 16 (**92/92 pytest passing** across 20 active test files / 24 test modules, `0` ruff errors, `0` OpenAPI warnings, `0` migration drift, `0` TypeScript build errors, `125` pre-warmed neural TTS clips, and `0` live browser console errors).

## 2. Authoritative Living Documents

| File | Responsibility |
|---|---|
| [PROJECT_MASTER_CONTEXT.md](PROJECT_MASTER_CONTEXT.md) | Single-source-of-truth project summary & current codebase state |
| [AGREED_DECISIONS.md](AGREED_DECISIONS.md) | Locked architectural decisions (`ADR-011`–`ADR-024`) & deferred items |
| [PRODUCTION_ENGINEERING_STANDARDS.md](PRODUCTION_ENGINEERING_STANDARDS.md) | Binding layered DRF, pagination, resilience, rollback & security standards (`ADR-023`) |
| [ARCHITECTURE_AND_MODELS_SPEC.md](ARCHITECTURE_AND_MODELS_SPEC.md) | Technology stack, C4/sequence/ER diagrams, and all 42 model classes |
| [USER_STORIES.md](USER_STORIES.md) | Confirmed user stories (`US-001`–`US-023`, 22 in-scope done, 1 deferred) |
| [SPRINT_TASKS_AND_QA.md](SPRINT_TASKS_AND_QA.md) | Complete Sprint 0–8 task backlog (`EVOT-1`–`EVOT-94`) & mandatory QA checklists |
| [JIRA_CARDS_AND_SCRUM_TRACKER.md](JIRA_CARDS_AND_SCRUM_TRACKER.md) | Live Jira (`F2`) card inventory, sprint summary & Scrum progress ledger |
| [DOCUMENTATION_RULES.md](DOCUMENTATION_RULES.md) | Binding formatting, writing, terminology, hyperlink & diagram rules for the FYP Word/PDF report |
| [AGENTS.md](AGENTS.md) | Multi-agent roles, ownership boundaries & workflow rules |
| [diagrams/README.md](diagrams/README.md) | Mermaid `.mmd` sources and rendered `.svg`/`.png` architecture diagrams |

### Historical Phase-1 Baseline Specifications (Retained for Audit Continuity)

`PROJECT_CONTEXT.md`, `SYSTEM_ARCHITECTURE.md`, `DATABASE_DESIGN.md`, `ELECTION_LIFECYCLE.md`, `SECURITY_ARCHITECTURE.md`, `DATA_IMPORTS.md`, `API_STANDARDS.md`, `INFRASTRUCTURE_AND_DEPENDENCIES.md`, `TESTING_AND_QUALITY.md`, `IMPLEMENTATION_ROADMAP.md`, and `ARCHITECTURE_DECISIONS.md` preserve the Phase-1 planning baseline prior to the Phase-2 `ADR-011`–`ADR-024` implementation.

## 3. Delivered Architecture Summary

- **Backend (`backend/`)**: Python 3.13, Django 6.1.3, Django REST Framework 3.18.3 (14 apps under `/api/v1/`), PostgreSQL 16 (with `BEFORE UPDATE OR DELETE` immutability triggers), Redis 7, Celery 5.6.2, Mailpit, `webauthn 2.7.0`, `cryptography 46.0.5`, `edge-tts 7.4.2`, `gemini-3.5-flash-lite` primary + local Ollama `qwen2.5:1.5b` offline failover, private CSV retention (`PRIVATE_IMPORTS_ROOT`), and zero-warning `drf-spectacular` OpenAPI 3 docs.
- **Frontend (`frontend/`)**: React 19, Vite 6.2, TypeScript 5.7, Tailwind CSS 4.3, Radix UI, Recharts, self-hosted `@fontsource/inter` and `@fontsource/gulzar` fonts, Blind-User-First Voter Booth (direct `/` Urdu-first, 4-Priority × 3-Persistence `TtsQueueEngine`, Speaker Echo-Safe default STT + `Alt+B` Headphone Full-Duplex Barge-In, 5-zone standard-keyboard controls, client-side RSA blinding, 10s auto-logout receipt), and `React.lazy` code-split 12-route Admin Portal.
- **Local Deployment (`compose.yaml`)**: 100% local Docker Compose (`db`, `redis`, `mailpit`, `backend`, `celery_worker`, `frontend`) with zero cloud storage required.
