# WILDLIFE RESCUE PARK — Project Bible v1.0

**Document status:** APPROVED  
**Version:** 1.2.0  
**Project type:** Roblox experience  
**Working title:** Wildlife Rescue Park (not yet a final public brand name)  
**Product owner:** User / Project Owner  
**Product design partner:** ChatGPT  
**Engineering team:** Claude agent team  

---

## Start here

This folder is the initial source-of-truth package for the project. Read the files in this order:

1. `00_MASTER_PROJECT_VISION.md` — what the game is, who it is for, and what experience it promises.
2. `01_PROJECT_BIBLE_AND_RULES.md` — design principles, terminology, feature status rules, and how decisions are governed.
3. `02_AI_TEAM_COLLABORATION_PROTOCOL.md` — how the Claude agents should receive, clarify, implement, and report work.
4. `03_INITIAL_PRODUCT_BASELINE.md` — the currently agreed systems and the first playable scope.
5. `04_DECISION_LOG.md` — decisions and unresolved questions.
6. `05_FIRST_HANDOFF_TO_CLAUDE.md` — ready-to-send onboarding brief for the Claude Assistant Manager.

## Important status rule

Not every idea discussed during brainstorming is an approved feature. Every requirement must have a status:

- **PROPOSED** — an idea being explored; do not build it yet.
- **APPROVED** — the product direction is accepted, but technical details may still be missing.
- **SPECIFIED** — acceptance criteria and implementation requirements are documented; engineering may begin after assignment.
- **IMPLEMENTED** — code/content has been produced.
- **VERIFIED** — tested in Roblox Studio and accepted against the specification.
- **DEPRECATED** — superseded or removed; retain the record for history.

`UNDER_REVIEW` marks a document or pull request in review. It is never a feature status (DR-012).

When a document conflicts with another, prefer the latest approved entry in `04_DECISION_LOG.md`. If the conflict is unclear, stop and ask ChatGPT as Product Director (DR-011), or the Project Owner for matters reserved in DR-011, rather than silently choosing.

## How to use this package

- This package is stored in the project's GitHub repository under `docs/project-bible/`.
- Keep the exact version and status visible in each document.
- Claude agents should read relevant documents before planning or coding.
- Update the decision log when a material product or technical decision changes.
- Never mark a feature `VERIFIED` merely because code was generated; it must be tested in Roblox Studio.

## Current project state

This is a **foundation package**, not a complete production specification. It captures the direction established so far and identifies the decisions that still need to be made. It deliberately does not invent final UI layouts, exact biological timings, balancing numbers, technical architecture, or monetization prices.

## Changelog

| Date | Version | Section | Change | Reason |
|---|---|---|---|---|
| 2026-12-10 | 1.2.0 | How to use this package | Unclear conflicts go to ChatGPT as Product Director, or to the Project Owner for matters reserved in DR-011. No other rule changed. | DR-011; Product Director review comment on PR #4 |
| 2026-12-10 | 1.1.0 | Header; Important status rule | Document status set to APPROVED. Note added that `UNDER_REVIEW` applies only to documents and pull requests. | DR-012, DR-013 |
| 2026-12-10 | 1.0.1 | Start here; How to use this package | Editorial only: file paths updated after the move to `docs/project-bible/`, and the storage-location note now states the actual location. No rule, status, or decision changed. | Documentation migration Phase 1 (`docs/PROJECT_DOCUMENTATION_WORKFLOW.md` section 5) |
| 2026-12-10 | 1.0.0 | All | Initial baseline | — |
