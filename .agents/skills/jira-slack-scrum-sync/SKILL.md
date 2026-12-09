---
name: jira-slack-scrum-sync
description: >-
  Syncs sprint progress, user stories, tasks, scrum standups, and QA results with
  Jira (F2 — FYP 2026 project) and Slack channels (#evot-standup, #evot-jira-feed,
  #evot-ci-qa, #evot-architecture), keeping docs/JIRA_CARDS_AND_SCRUM_TRACKER.md,
  docs/SPRINT_TASKS_AND_QA.md, and docs/USER_STORIES.md aligned.
---

# Jira & Slack Scrum Sync Workflow

Use this skill with Zapier MCP (`Jira Software Cloud` on `umt-team-qmuvu6ri` project **`F2`** and `Slack` on `FYP 2026`).

## 1. Source of Truth Mapping
- **Authoritative Decisions**: `E-Voting-System-For-Visually-Impaired/docs/AGREED_DECISIONS.md` (`ADR-011`–`ADR-021`).
- **Epics & Stories**: `E-Voting-System-For-Visually-Impaired/docs/USER_STORIES.md` (`EPIC-AUTH`–`EPIC-AI` + `EPIC-DEFERRED`, `US-001`–`US-017`).
- **Sprint Tasks & QA**: `E-Voting-System-For-Visually-Impaired/docs/SPRINT_TASKS_AND_QA.md`.
- **Live Jira `F2` Card Inventory & Scrum Tracker**: `E-Voting-System-For-Visually-Impaired/docs/JIRA_CARDS_AND_SCRUM_TRACKER.md`.
- **Jira CSV Export**: `E-Voting-System-For-Visually-Impaired/docs/jira-backlog.csv`.

## 2. Safety & Confirmation Rule
- **Reads** (listing sprints, checking issue status, reading channel context) require no confirmation.
- **Writes** (creating/updating Jira issues, moving issues to sprints, posting Slack channel messages) **must show the exact payload/summary to the user and get explicit confirmation first**.

## 3. Slack Channel Posting Conventions
- **`#evot-standup`**: Daily/session scrum update (`Completed`, `Next`, `Blockers`).
- **`#evot-jira-feed`**: Issue transition notifications (`F2-xx` moved to `In Progress` / `Done`).
- **`#evot-ci-qa`**: `ruff check`, `pytest`, and `npm run build` / defense dry-run results.
- **`#evot-architecture`**: ADR updates (`ADR-011`–`ADR-021`), schema/diagram changes (`docs/diagrams/*.mmd`), and DB constraint additions.

## 4. Sync Procedure
1. Read `docs/JIRA_CARDS_AND_SCRUM_TRACKER.md` and `docs/SPRINT_TASKS_AND_QA.md`, and verify recent git commits / live Jira `F2` cards.
2. Update local living docs in `E-Voting-System-For-Visually-Impaired/docs/` and mirror to `workspace/docs/`.
3. Propose the exact Jira issue creations/transitions/comments and Slack messages to the user.
4. Execute Jira writes and Slack posts via Zapier MCP only after user approval, then record the newly assigned live `F2-xx` keys in `docs/JIRA_CARDS_AND_SCRUM_TRACKER.md`.
