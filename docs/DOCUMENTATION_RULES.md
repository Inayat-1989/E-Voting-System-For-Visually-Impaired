# FYP Documentation Rules (Binding Specification)

This file is the single binding rulebook for authoring, editing, formatting, and auditing `Documentation Template/E-Voting-System-Documentation.docx` and `Documentation Template/E-Voting-System-Documentation.pdf`. Every rule below is derived from the official template `Documentation Template/FYP Product-Based Template ver 2.0.docx` (University of Management and Technology, Department of Software Engineering) and approved project instructions.

---

## 1. Strict Template Fidelity Rules

1. **Source of Truth Template**: `Documentation Template/FYP Product-Based Template ver 2.0.docx` (never modify or overwrite the original template file).
2. **Zero Unrequested Additions**: If a chapter, section, subsection, subtitle, callout box, shaded code block, summary table, chart, or diagram is **not** present in the template, **do not insert it**. Only include elements explicitly defined or instructed by the template.
3. **Preserve Exact Template Styles (Do Not Override)**:
   - Page size: US Letter (`8.5 in × 11.0 in`), margins: Top `1.00 in`, Bottom `0.88 in`, Left `1.25 in`, Right `1.25 in` (content width `6.00 in`).
   - Document default font (`docDefaults`): `Times New Roman` (`en-US`).
   - `Normal`: `Times New Roman`, `11 pt` (`sz=22`), color `auto` (black), justified (`jc=both`), space after `6 pt` (`120 dxa`).
   - `Heading 1` (based on `_Display Text`): `Arial`, `16 pt` (`sz=32`), bold, small caps, color `auto` (black), `pageBreakBefore`, bottom border `single`, `sz=36`, `space=3`, color `#808080`, space after `12 pt` (`240 dxa`), outline level `0`, numbered (`numId=2`, except front-matter headings which suppress numbering with `numId=0` and are centered).
   - `Heading 1 - Format Only`: Same appearance as `Heading 1`, outline level `9` (excluded from TOC), used for `Revision Chart`.
   - `Heading 2`: `Arial`, `14 pt` (`sz=28`), bold, color `auto` (black), `keepNext`, space before `12 pt`, space after `6 pt`, numbered (`numId=2, ilvl=1`).
   - `Heading 3`: `Arial`, `11 pt` (inherited), bold, color `auto` (black), `keepNext`, space before `12 pt`, space after `6 pt`, numbered (`numId=2, ilvl=2`).
   - `Caption`: `Times New Roman`, `11 pt`, bold, color `auto` (black), space before `6 pt`.
   - `List Paragraph`: `Times New Roman`, `11 pt`, left indent `720 dxa`, contextual spacing.
   - `TOC 1`: `Times New Roman`, `10 pt`, bold, ALL CAPS, space before `6 pt`, left aligned.
   - `TOC 2`: `Times New Roman`, `10 pt`, small caps, left indent `216 dxa`, space after `0 pt`.
   - `TOC 3`: `Times New Roman`, `11 pt`, italic, left indent `446 dxa`, space after `0 pt`, right dot-leader tab at `8640 dxa`.
   - `Table of Figures` (`TableofFigures`): `Times New Roman`, `11 pt`, left indent `400 dxa`, hanging `400 dxa`, right dot-leader tab at `8640 dxa`.
   - `Hyperlink`: color `#0000FF`, single underline.
   - `Comment` (`Comment0`): Template instruction notes only (`#000080`, italic, `10 pt`). **Must be completely removed** from the final document.
4. **Preserve Exact Per-Table Formatting (Do Not Unify Outliers)**:
   - Clone the exact `<w:tblPr>`, `<w:tblBorders>`, `<w:tcPr>`, `<w:shd>`, and header run formatting (`<w:rPr>`) from the corresponding template table:
     - **Table 1 (Document Revision Chart)**: `Normal Table`, `single` border `sz=12`, `color=auto`, `Verdana 8 pt` in header/cells, `shd0=auto`, no zebra striping. Columns: `Version | Primary Author(s) | Description of Version | Date Completed`.
     - **Table 2 (List of acronyms and definitions)**: `Normal Table`, `single` border `sz=4`, `color=auto`, bold header, no shading. Columns: `Acronym | Definition`.
     - **Tables 3, 4, 5 (Domain Categories, Technologies, Cloud Platforms)**: Exact `8×2`, `9×2`, `4×2` grids, **no added header row**, `Normal Table`, `single` border `sz=4`, `color=auto`, no shading. Tick applicable options and explain them in the paragraph below each table.
     - **Table 6 (List of Stakeholders)**: `Normal Table`, `sz=4`, `color=auto`, bold header, no shading. Columns: `Stakeholder | Role in System`.
     - **Table 7 (Feature Comparison)**: `Table Grid`, bold `12 pt` header, no shading.
     - **Epic User Story Tables**: `Table Grid`, no shading. Exact 6 columns: `PB-ID | User Story | Priority | Acceptance Criteria | Story Points | Status`.
     - **Selected Features of Product Backlog**: `Table Grid`, no shading. Exact 6 columns: `PB-ID | User Story | Priority | Acceptance Criteria | Story Points | Status`.
     - **Team Capacity**: `Normal Table`, `sz=4`, `color=auto`, no shading. Exact 4 columns: `Member | Days Available | Hours/Day | Total Hours`.
     - **Sprint Backlog**: `Table Grid`, no shading. Exact 8 columns: `SP-ID | Task Name | Related Product Backlog ID | Assigned To | Status | Estimated Effort (Hours) | Actual Effort (Hours) | Comments`.
     - **Extended Test Cases**: `Table Grid`, 6-column grid, 15-row template structure (merged metadata rows `Test Case ID` / `Test Designed By`, `Epic Name and Backlog ID` / `Test Design Date`, `Test Priority` / `Test Executed by`, `Test Title` / `Test Executed Date`, `Description`, `Selenium Web Driver Test created` / `Automated Test created`, `Dependencies`, step header `Step | Test Step | Test Data | Expected Result | Actual Result | Status`, step rows, `Post Condition`), bold header text, no shading.
     - **Status of Sprint Backlog**: `Table Grid`, bold header, no shading. Exact 6 columns: `ID | Task Name | Related Product Backlog ID | Owner | Status | Notes`.
     - **Stakeholder Feedback**: `Table Grid`, bold header, no shading. Exact 2 columns: `Feedback Source | Comments`.
     - **Metrics Overview**: `Table Grid`, bold header, no shading. Exact 2 columns: `Metric | Value`.
     - **Review Action Items / Next Steps & Retrospective Action Items**: `Table Grid`, bold header, no shading. Exact 3 columns: `Action Item | Owner | Due Date`.
     - **Traceability Tables (Compact Format, Option 2)**: `Normal Table`, `single` border `sz=4`, `color=#000000`, header text in `Book Antiqua 12 pt bold #1F497D`, no shading. Exact 4 columns: `PB-ID | PID | PB-ID | PID` and `PB-ID | TID | PB-ID | TID`.
   - **Forbidden Custom Colors**: Never introduce `#01411C`, `#0B6E4F`, `#F2F7F4`, `#FEF3C7`, `#FEE2E2`, or any color not present in the original template XML.
5. **Exact Section Structure & Pagination**:
   - **Section 0 (Cover Page)**: `different_first_page_header_footer = True` (no footer on page 1). Contains only the exact template lines: Project Title (no custom subtitle), UMT logo, `Submitted By` + student names & IDs, `Bachelor of Science in Software Engineering (BSSE)`, `Session`, `Project Supervisor`, `Co-Supervisor (if-any)`, `Department of Software Engineering`, `School of Systems and Technology`, `University of Management and Technology`, `C-II Johar Town Lahore Pakistan`.
   - **Section 1 (Front Matter, Upper Roman Numerals `I, II, III...`)**: `Dedication`, `Final Approval`, `Acknowledgment`, plain tab-aligned **Project Brief** lines (`Project Title`, `Objective`, `Undertaken by`, `Supervised by`, `Starting Date`, `Completion Date`, `Tools Used`, `Operating System`, `Documentation` — **not** a captioned table, so `Table 1` is the Revision Chart and `Table 2` is List of Acronyms), `Plagiarism Report`, `Declaration Form`, `Abstract`, `Revision Chart` (`Heading 1 - Format Only`), `Table of Contents`, `Definitions and Acronyms`, `List of Figures`, `List of Tables`.
   - **Section 2 (Main Chapters 1–12, Arabic Numerals starting at `1`)**: Footer keeps the template's exact `PAGE` and `NUMPAGES` fields with `<Project Name>` replaced by `E-Voting System for Visually Impaired Voters`.
6. **Mandatory Template Instruction (`Comment0`) Compliance**:
   - `1.7 Artificial Intelligence features`: Describe at least three AI functionalities with functional requirement outlines.
   - `1.14.1 Third-Party Code & Assets`: List external libraries, frameworks, datasets, and assets with their licenses and clearance.
   - `2.1 Customer`: Fill only if there is a contracted client; otherwise state concisely that the project has no contracted client.
   - `3.1 List of Actors`: Every actor listed in `3.1` **must** also appear in `2.2 Stakeholders` with the exact same name.
   - `3.2 Product Backlog`: Every epic starts with a short paragraph naming its purpose, actors, and user story IDs, followed by a captioned 6-column table.
   - `4.x.6 Extended Test Cases`: Provide a separate test case for each user story.
   - `Chapter 7`: Use **only** Option 2 (Compact Format) and delete Option 1 completely. Leave no active requirement without an ID.
   - `Chapter 8`: Calculate `%completion` from `7.1.1`, `%accuracy` from `7.1.1` and `7.1.2`, and `%correctness` from `7.1.2`.
   - `Chapter 11`: Use consistent IEEE format grouped into Books, Journals, Articles, Research papers, and Other References.
   - `12.2 Pre-requisites`: Derived directly from development setup, deployment setup, and external system dependencies.

---

## 2. Natural Formal Human Writing Rules (Anti-AI Style)

1. **Tone**: Write like a disciplined undergraduate Software Engineering student producing a formal technical report—clear, factual, direct, plain, and concise.
2. **Banned AI Clichés & Promotional Words**: Never use any of the following words or phrases (case-insensitive, including plural/inflected forms where applicable):
   - `delve`, `delving`, `tapestry`, `testament`, `paramount`, `pivotal`, `realm`, `landscape`, `beacon`, `cornerstone`, `linchpin`, `synergy`, `holistic`, `comprehensive`, `robust`, `seamless`, `seamlessly`, `leverage`, `leveraging`, `utilize`, `utilizing`, `cutting-edge`, `state-of-the-art`, `groundbreaking`, `revolutionary`, `transformative`, `meticulous`, `meticulously`, `underscore`, `underscores`, `crucial`, `vital`, `foster`, `fostering`, `streamline`, `streamlining`, `elevate`, `empower`, `empowering`, `harness`, `harnessing`, `bolster`, `orchestrate`, `navigate the complexities`, `bridge the gap`, `bridges both gaps`, `foundational guarantees`, `myriad`, `plethora`, `endeavor`, `multifaceted`, `intricate`, `nuanced`, `ever-evolving`, `game-changer`, `notably`, `remarkably`, `unprecedented`, `aforementioned`, `thereby ensuring`, `it is worth noting`, `in today's digital age`, `in conclusion, it can be seen`, `moreover` (at start of sentence stacked repeatedly), `furthermore` (at start of sentence stacked repeatedly).
3. **Punctuation & Sentence Rhythm**:
   - **No em-dashes (`—`)** in running prose paragraphs. Use commas, parentheses, colons, or two separate sentences instead. (En-dashes `–` are allowed strictly for numeric/date ranges such as `2023–2027` and `US-001–US-003`.)
   - Avoid bloated 3-clause rhetorical sentences and stacked transition words (`Furthermore, ... Moreover, ... Consequently, ...`).
   - Prefer short-to-medium concrete sentences stating exact facts, endpoints, table names, and rules.
   - Vary sentence openings naturally; do not start every paragraph in a section with the same phrase.

---

## 3. Strict Single-Term Consistency (Zero Synonyms / Antonyms)

Use **one fixed canonical term** for each concept throughout the entire document. Never rotate synonyms or pair a word with its antonym for stylistic variety.

| Concept | Canonical Term (ALWAYS USE) | Forbidden Variants / Synonyms (NEVER USE) |
|---|---|---|
| Person casting a ballot | `voter` | `elector`, `ballot caster`, `participant` (for voter), `end user` (when meaning voter) |
| Visually impaired voter | `visually impaired voter` | `sightless voter`, `non-sighted person`, `unsighted voter` |
| System administrator | `administrator` | `admin` (in prose; code identifiers like `SUPER_ADMIN` or `AdminSession` are allowed), `staff member`, `official` (for admin), `sysadmin` |
| Civil-registry person | `citizen` | `resident`, `civilian`, `individual` (for citizen record) |
| Vote record / sheet | `ballot` | `voting slip`, `ballot paper` (except when referring to traditional paper ballots), `ticket` |
| Submitting a ballot | `cast` / `submit` | `lodge`, `drop`, `deposit`, `file` (a ballot) |
| Blocking an invalid action | `reject` | `deny`, `forbid`, `prohibit`, `disallow`, `bar` (in prose; exact HTTP/model names like `DELETE_FORBIDDEN` or `NonDeletableModel` are allowed) |
| Stopping before completion | `block` | `halt`, `prevent from proceeding` (use `block` strictly for reconciliation/gate checks) |
| Checking validity | `verify` | `confirm validity`, `authenticate` (use `authenticate` strictly for login) |
| Logging in | `authenticate` or `log in` | `sign in`, `log on`, `enter the system` |
| Saving to database | `store` | `save`, `persist`, `keep` (for DB records; `retain` is reserved strictly for permanent CSV files) |
| Recording an event | `record` | `log` (use `record` for `AuditEvent` and `ElectionEvent`), `capture` |
| Showing on screen | `display` | `render`, `present`, `exhibit`, `showcase`, `surface` |
| Reading aloud via TTS | `speak` | `narrate`, `announce`, `utter`, `read out` (use `speak` consistently) |
| Choosing a candidate | `select` | `pick`, `choose`, `opt for` |
| Permanent civil record | `NadraCitizen` | — (always exact model name) |
| Election-scoped voter | `Voter` | — (always exact model name) |
| Anonymous cast ballot | `AnonymousBallot` | — (always exact model name) |
| Maker-Checker item | `approval request` | `change ticket`, `pending ticket`, `review item` |
| CSV upload job | `import batch` | `upload job`, `ingestion batch`, `CSV job` |
| Electoral seat area | `constituency` | `district`, `zone`, `electorate` (for constituency) |
| National / Provincial seat | `NA` / `PA` (or `National Assembly` / `Provincial Assembly`) | `federal seat`, `regional seat` |
| Laptop voting interface | `Voter Booth` | `voting kiosk`, `polling booth UI`, `voter portal` |
| Management web interface | `Admin Portal` | `admin console`, `admin panel` (except page title), `back office` |
| Fingerprint hardware | `fingerprint sensor` | `fingerprint reader`, `biometric scanner`, `touch sensor` |

---

## 4. Clickable Internal Hyperlink Rules

1. Every `Heading 1`, `Heading 2`, `Heading 3` (front matter and chapters) and every `Figure N:` / `Table N:` caption **must** contain a unique OOXML bookmark (`<w:bookmarkStart w:id="..." w:name="_Toc..."/>` ... `<w:bookmarkEnd w:id="..."/>`).
2. Every entry in the **Table of Contents**, **List of Figures**, and **List of Tables** **must** wrap its display label, tab leader, and `PAGEREF _Toc... \h` page number inside `<w:hyperlink w:anchor="_Toc..." w:history="1">`.
3. Every in-text cross-reference (`Section X.Y`, `Chapter X`, `Table N`, `Figure N`) **must** be an internal `<w:hyperlink w:anchor="...">` pointing to the matching bookmark.
4. Verification in exported PDF (via PyMuPDF `page.get_links()`): **0 dangling anchors** and **0 broken or mismatched `LINK_GOTO` page destinations**.

---

## 5. Diagram & Visual Asset Rules

1. Keep the official rendered diagrams from `E-Voting-System-For-Visually-Impaired/docs/diagrams/` verbatim (`c4-level1-context.png`, `c4-level2-container.png`, `c4-level3-components.png`, `erd-domain-models.png`, `sequence-blind-signature-voting.png`).
2. All custom-generated diagrams (Context Diagram, DFD Level 0, Epic vs. User Story, Sprint Design Class Diagrams, Sprint Sequence Diagrams, Code Diagram) must use **neutral black/white/gray** styling only (`#000000` / `#222222` text and lines, `#FFFFFF` / `#F2F2F2` / `#E6E6E6` fills, **no** colored header banners).
3. Draw arrowheads as explicit `<polygon>` / `<polyline>` geometry (do not rely on SVG `<marker>` tags, which MuPDF ignores).
4. Do not place raw Arabic/Urdu script inside PyMuPDF-rendered SVGs (use Roman Urdu or English labels inside SVG diagrams to prevent disconnected glyphs).

---

## 6. Project Metadata & 8-Sprint Timeline

- **Project Title**: `E-Voting System for Visually Impaired Voters`
- **Team Members**:
  - `Inayat Ullah` (`S2023065045`) — Lead & FYP Documentation Owner
  - `Salar Khan` (`S2023065088`)
  - `Uzair Amin` (`S2023065101`)
- **Project Supervisor**: `Dr. Amber Sultan` (`amber.sultan@umt.edu.pk`)
- **Co-Supervisor**: `None`
- **Session**: `Fall 2023 – Spring 2027`
- **8-Sprint Schedule**:
  - **FYP-I (March 2026 – July 2026 — Planning, Documentation & Phase 1 Prototype)**:
    - Sprint 1: `March 2, 2026 – March 31, 2026`
    - Sprint 2: `April 6, 2026 – May 5, 2026`
    - Sprint 3: `May 11, 2026 – June 9, 2026`
    - Sprint 4: `June 15, 2026 – July 14, 2026`
  - **FYP-II (October 2026 – January 2027 — Phase 2 Production Development, Testing & Maintenance)**:
    - Sprint 5: `October 1, 2026 – October 28, 2026`
    - Sprint 6: `November 2, 2026 – November 27, 2026`
    - Sprint 7: `November 30, 2026 – December 24, 2026`
    - Sprint 8: `December 26, 2026 – January 6, 2027`
