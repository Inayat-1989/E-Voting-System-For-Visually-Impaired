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
- **Authoritative Decisions**: `E-Voting-System-For-Visually-Impaired/docs/AGREED_DECISIONS.md` (`ADR-011`–`ADR-022`).
- **Epics & Stories**: `E-Voting-System-For-Visually-Impaired/docs/USER_STORIES.md` (`EPIC-AUTH`–`EPIC-AI` + `EPIC-DEFERRED`, `US-001`–`US-018`).
- **Sprint Tasks & QA**: `E-Voting-System-For-Visually-Impaired/docs/SPRINT_TASKS_AND_QA.md`.
- **Live Jira `F2` Card Inventory & Scrum Tracker**: `E-Voting-System-For-Visually-Impaired/docs/JIRA_CARDS_AND_SCRUM_TRACKER.md`.
- **Jira CSV Export**: `E-Voting-System-For-Visually-Impaired/docs/jira-backlog.csv`.

## 2. Safety & Confirmation Rule
- **Reads** (listing sprints, checking issue status, reading channel context) require no confirmation.
- **Writes** (creating/updating Jira issues, moving issues to sprints, posting Slack channel messages) **must show the exact payload/summary to the user and get explicit confirmation first**.

## 3. Slack Posting Conventions (`FYP 2026` — Active Channel `#all-fyp-2026` `C0C8NKNJ1DF`)
- **Always post as user (NOT Zapier bot)**: Use `slack_send_channel_message` with `as_bot: "no"`, `add_edit_link: "no"`, and `link_names: "yes"`.
- **Always use real Slack User ID mentions** (never plain-text names):
  - **Inayat Ullah**: `<@U0C8NKNFJG1>`
  - **Salar Khan**: `<@U0C9U1W3Z5L>`
  - **Uzair**: `<@U0C9JK3PE1Z>`
- **Formatting**: Use clean Slack `mrkdwn` (`*Bold Headers*`, short 1-line bullets, clear spacing between sections — avoid dense walls of text).
- **Channel Mapping** (use `#all-fyp-2026` until dedicated channels are created):
  - **`#evot-standup`**: Daily/session scrum update (`Completed`, `Next`, `Blockers`).
  - **`#evot-jira-feed`**: Issue transition notifications (`F2-xx` moved to `In Progress` / `Done`).
  - **`#evot-ci-qa`**: `ruff check`, `pytest`, and `npm run build` / defense dry-run results.
  - **`#evot-architecture`**: ADR updates (`ADR-011`–`ADR-022`), schema/diagram changes (`docs/diagrams/*.mmd`), and DB constraint additions.

## 4. Sync Procedure & Tool Safety Notes
1. Read `docs/JIRA_CARDS_AND_SCRUM_TRACKER.md` and `docs/SPRINT_TASKS_AND_QA.md`, and verify recent git commits / live Jira `F2` cards.
   - When calling `jira_software_cloud_find_issues_via_jql`, always pass a compact `fields` list (e.g., `["summary","status","issuetype","assignee","customfield_10020"]`) to avoid oversized 250 KB+ JSON responses.
2. Update local living docs in `E-Voting-System-For-Visually-Impaired/docs/` and mirror to `workspace/docs/`.
3. Propose the exact Jira issue creations/transitions/comments and Slack messages to the user.
4. Execute Jira writes and Slack posts via Zapier MCP only after user approval, then record the newly assigned live `F2-xx` keys in `docs/JIRA_CARDS_AND_SCRUM_TRACKER.md`.
   - **Important Jira Write Rule (Avoid HTTP 400 `INVALID_ARGUMENT`)**: Do **not** use `jira_software_cloud_create_issue` or `jira_software_cloud_update_issue` with nested `dynamic_properties` containing `::` keys (`string::summary`, `user::reporter`, etc.), which can trigger `HTTP 400 INVALID_ARGUMENT` or `params: null` during tool-call serialization. Instead, use `jira_software_cloud_make_api_mutating_request` (`_zap_raw_request`) against `https://api.atlassian.com/ex/jira/22840c00-1a94-4054-9774-cc330f3d7197/rest/api/2/issue` with `headers: {"Content-Type": "application/json"}`, plus `jira_software_cloud_move_issue_to_sprint` and `jira_software_cloud_add_comment_to_issue`, in small batches (3–4 calls per turn).
