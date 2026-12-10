# 04 — DECISION LOG

**Version:** 1.3.0  
**Status:** APPROVED  
**Purpose:** Record material product and technical decisions so no agent silently changes the direction.

## Decision entries

### DR-001 — Working project identity
- **Date:** 2026-12-10
- **Decision:** Use **Wildlife Rescue Park** as the working title.
- **Status:** APPROVED as working title only.
- **Not decided:** Final public title, logo, and brand identity.

### DR-002 — Target market
- **Date:** 2026-12-10
- **Decision:** Target global and Indonesian players from the beginning.
- **Implication:** Plan English and Bahasa Indonesia localization from the start.
- **Status:** APPROVED.

### DR-003 — Product genre and scale
- **Date:** 2026-12-10
- **Decision:** Simulation is the primary genre, supported by habitat building/tycoon, collection, exploration, and social multiplayer elements.
- **Development approach:** Start with a small vertical slice and expand based on testing.
- **Status:** APPROVED.

### DR-004 — Ecological organization
- **Date:** 2026-12-10
- **Decision:** Organize ecosystems using terrestrial, aquatic, and transitional/wetland groupings, with nested subhabitats and overlapping species associations.
- **Important distinction:** Endemic status is geographic, not an ecosystem or habitat category.
- **Status:** APPROVED.

### DR-005 — Habitat compatibility
- **Date:** 2026-12-10
- **Decision:** Animals cannot be placed arbitrarily. Species-specific habitat compatibility and environmental requirements must be checked.
- **Status:** APPROVED.

### DR-006 — Player exploration
- **Date:** 2026-12-10
- **Decision:** Players should be able to explore the sanctuary they build. Exploration methods must suit the environment; a canoe/river route is a first-slice candidate.
- **Status:** APPROVED.

### DR-007 — Animal individual and lifecycle systems
- **Date:** 2026-12-10
- **Decision:** Design animals as individuals with sex/lifecycle information, unique identity, family relationships, and species-specific behavior. Conservation breeding and population management are desired long-term systems.
- **Status:** APPROVED DIRECTION; detailed implementation is deferred.

### DR-008 — Species-specific behavior
- **Date:** 2026-12-10
- **Decision:** Animal movement, daily routines, feeding, resting, social behavior, parenting, and environmental responses should vary by species.
- **Status:** APPROVED DIRECTION; detailed behavior profiles require research and specification.

### DR-009 — First-region candidate
- **Date:** 2026-12-10
- **Decision:** Begin development planning around Borneo rainforest and connected river/wetland environments.
- **Status:** APPROVED AS INITIAL DIRECTION; exact map and subhabitats remain open.

### DR-010 — Monetization philosophy
- **Date:** 2026-12-10
- **Decision:** Free-to-play with optional, fair monetization. Core habitat compatibility and normal gameplay should not be paywalled; do not sell endangered animals or guaranteed rare offspring.
- **Status:** APPROVED DIRECTION; product catalog and pricing remain open.

### DR-011 — Product Director mandate for ChatGPT
- **Date:** 2026-12-10
- **Request / context:** The Project Owner delegated decision authority to ChatGPT so that work does not wait for Project Owner approval on every decision.
- **Options considered:** (a) Keep Project Owner approval for every decision, as in 01 §1 and 02 §1–§2. (b) Delegate operational, product design, documentation, and technical decisions to ChatGPT within stated limits. The Project Owner chose (b).
- **Decision:**
  1. ChatGPT, as Product Director, may make operational, product design, documentation, and technical decisions without waiting for Project Owner approval on each one.
  2. ChatGPT may evaluate and approve work results and pull requests against the Project Bible and the product vision.
  3. When a pull request passes review, ChatGPT may approve and merge it without waiting for Project Owner confirmation.
  4. The Claude Assistant Manager continues to coordinate all agents and reports progress to ChatGPT.
  5. Every important decision is recorded in this decision log with its rationale, impact, and status.
  6. Without Project Owner approval, no one may change the core vision, incur costs, change ownership, or take major actions that cannot be undone.
  7. The Project Owner receives periodic reports on progress, decisions, blockers, and next steps.
  8. If an agent instruction conflicts with a ChatGPT decision, the conflicting change is stopped and reported for resolution.
- **Rationale:** Remove the wait for Project Owner approval on every decision, while the Project Owner keeps authority over the core vision, costs, ownership, and irreversible actions.
- **Impacted documents / systems:** 01 §1 and 02 §1–§2 (approval authority; where they conflict with this entry, this entry prevails while the mandate is in force); `docs/AGENT_RESPONSIBILITY_MATRIX.md`; `docs/CHANGE_MANAGEMENT.md`; `docs/PROJECT_DOCUMENTATION_WORKFLOW.md`; `README.md`; `reports/PROJECT_STATUS.md`.
- **Status:** APPROVED, in force from 2026-12-10. The Project Owner keeps the highest decision authority and may change or revoke this mandate at any time. Pending: ChatGPT has no confirmed write access to the GitHub repository, so how merges approved by ChatGPT are executed is still to be decided by the Project Owner.
- **Approved by:** Project Owner, 2026-12-10.

### DR-012 — Review status for documents and pull requests
- **Date:** 2026-12-10
- **Request / context:** The documentation workflow needs a status for documents and changes that are in an open pull request. 01 §2 defines feature statuses only.
- **Options considered:** (a) Keep PROPOSED until approval. (b) Add `UNDER_REVIEW` for documents and pull requests only.
- **Decision:** Add `UNDER_REVIEW`. It applies only to documents and pull requests in review and is never used as a feature status. Feature statuses remain as defined in 01 §2.
- **Rationale:** Distinguish work in review from untouched proposals without changing the feature status model.
- **Impacted documents / systems:** 01 §2; Project Bible README; `docs/PROJECT_DOCUMENTATION_WORKFLOW.md`; `docs/AGENT_RESPONSIBILITY_MATRIX.md`.
- **Status:** APPROVED.
- **Approved by:** ChatGPT as Product Director under DR-011; instruction delivered by the Project Owner on 2026-12-10.

### DR-013 — Project Bible document statuses
- **Date:** 2026-12-10
- **Request / context:** Project Bible headers used labels outside the status vocabulary ("Initial baseline", "APPROVED BASELINE", "APPROVED WORKFLOW BASELINE") or had no status.
- **Options considered:** Keep the labels as written, or map each document to the status vocabulary.
- **Decision:**
  1. Project Bible README: APPROVED.
  2. 00 Master Project Vision: APPROVED.
  3. 01 Project Bible and Rules: APPROVED.
  4. 02 AI Team Collaboration Protocol: APPROVED after the DR-011 update.
  5. 03 Initial Product Baseline: stays MIXED; per-row statuses are not changed.
  6. 04 Decision Log: APPROVED.
  7. 05 First Handoff to Claude: version 1.0.0, DEPRECATED, kept as an archive.
  8. Workflow documents in `docs/` stay PROPOSED until their updates are reviewed.
- **Rationale:** One status vocabulary across the Project Bible. 05 was a one-time onboarding brief that has already been used.
- **Impacted documents / systems:** Project Bible README, 00, 01, 02, 04, 05.
- **Status:** APPROVED.
- **Approved by:** ChatGPT as Product Director under DR-011; instruction delivered by the Project Owner on 2026-12-10.

## Change-log template

For future entries, use:

```text
### DR-XXX — Short decision title
- Date:
- Request / context:
- Options considered:
- Decision:
- Rationale:
- Impacted documents / systems:
- Status:
- Approved by:
```

## Current unresolved decisions

See section 12 of `03_INITIAL_PRODUCT_BASELINE.md`. Do not treat unresolved items as finalized by assumption.

### DR-014 — ChatGPT executes approved merges itself
- **Date:** 2026-12-10
- **Request / context:** DR-011 lets ChatGPT approve and merge pull requests, but its status noted that ChatGPT had no confirmed write access and that the way merges are executed on GitHub awaited a Project Owner decision.
- **Options considered:** (a) The Project Owner presses merge after ChatGPT approves. (b) ChatGPT merges approved pull requests itself.
- **Decision:** ChatGPT confirmed that it has a GitHub action for merging pull requests. It merges routine pull requests itself after review, once its approval is recorded on the pull request. The Project Owner does not need to press merge for routine approved work. Pull requests that touch matters reserved for the Project Owner in DR-011 still need the Project Owner's recorded approval before merge.
- **Rationale:** Removes the last manual step that DR-011 left open, without changing who approves what.
- **Impacted documents / systems:** `docs/PROJECT_DOCUMENTATION_WORKFLOW.md` section 7; `docs/AGENT_RESPONSIBILITY_MATRIX.md` section 6; `docs/CHANGE_MANAGEMENT.md` section 2; `reports/PROJECT_STATUS.md`.
- **Status:** APPROVED. Resolves the pending note in the DR-011 status. Branch protection on `main` is recommended by ChatGPT but remains the repository owner's decision and action.
- **Approved by:** ChatGPT as Product Director under DR-011. ChatGPT stated the decision in a review comment on PR #4 (a COMMENT review, not an approval) and confirmed it in its decisions delivered by the Project Owner in chat on 2026-12-10, 14:44 WIB. The entry is added to this log through PR #6.

### DR-015 — Working-rule documents approved
- **Date:** 2026-12-10
- **Request / context:** `docs/PROJECT_DOCUMENTATION_WORKFLOW.md`, `docs/AGENT_RESPONSIBILITY_MATRIX.md`, and `docs/CHANGE_MANAGEMENT.md` were PROPOSED. In a review comment on PR #4 (a COMMENT review, not an approval), ChatGPT asked for them to be set to APPROVED after final adjustments.
- **Options considered:** (a) Keep them PROPOSED. (b) Approve them after the review adjustments.
- **Decision:** Approve the three documents as the project's working rules, at version 1.0.0, after these adjustments: the merge procedure follows DR-014; references to the Project Owner as the routine approver point to DR-011; a document in review returns to its approval status (PROPOSED unless ChatGPT approves its content) before merge, so no document on `main` stays `UNDER_REVIEW`.
- **Rationale:** The folder structure, roles, and change control are already in use; approval makes them the official rules instead of a proposal.
- **Impacted documents / systems:** The three documents above; root `README.md`; `reports/PROJECT_STATUS.md`.
- **Status:** APPROVED when ChatGPT approves PR #6, which applies the adjustments; in force when PR #6 is merged.
- **Approved by:** ChatGPT as Product Director under DR-011, through its approval of PR #6. The direction to approve came from its review comment on PR #4 on 2026-12-10.

## Document changelog

| Date | Version | Section | Change | Reason |
|---|---|---|---|---|
| 2026-12-10 | 1.3.0 | Decision entries | DR-014 and DR-015 added. No earlier entry changed. | Product Director review comment on PR #4; decisions of 2026-12-10; recorded through PR #6 |
| 2026-12-10 | 1.2.0 | Header; Decision entries | Status APPROVED added to the header. DR-012 and DR-013 added. No earlier entry changed. | DR-012, DR-013 |
| 2026-12-10 | 1.1.0 | Decision entries | DR-011 added. No earlier entry changed. | Project Owner mandate, 2026-12-10 |
| 2026-12-10 | 1.0.0 | All | Initial decision log (DR-001 to DR-010) | — |
