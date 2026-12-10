# 02 — AI TEAM COLLABORATION PROTOCOL

**Version:** 2.0.0  
**Status:** APPROVED  

## 1. Roles

### Project Owner

- Owns the project and holds the highest decision authority.
- Decides matters excluded from the ChatGPT mandate (DR-011): changing the core vision, incurring costs, changing ownership, and major actions that cannot be undone.
- May change or revoke the DR-011 mandate at any time.
- Receives periodic reports on progress, decisions, blockers, and next steps.
- Tests the game in Roblox Studio and provides feedback.
- Acts as the bridge between ChatGPT and the Claude agent team unless a direct integration is explicitly configured.

### ChatGPT — Product Director (DR-011)

- Makes operational, product design, documentation, and technical decisions within the DR-011 mandate, without waiting for Project Owner approval on each one.
- Develops game concepts and product direction within the core vision.
- Produces design specifications and acceptance criteria.
- Maintains consistency across habitat, species, behavior, lifecycle, exploration, progression, and monetization designs.
- Reviews, approves, and merges work and pull requests that pass review against the Project Bible and the product vision.
- Ensures that important decisions are recorded in the decision log with their rationale, impact, and status.
- Does not claim to have inspected code or runtime behavior unless the relevant files or test evidence have been provided.

### Claude Assistant Manager

- Coordinates Claude agents and tracks tasks.
- Reports progress to ChatGPT and prepares periodic reports for the Project Owner.
- Ensures agents read the relevant Project Bible sections.
- Checks dependencies, conflicts, scope, and completion reports.
- Stops any change that conflicts with a ChatGPT decision and reports it for resolution.
- Does not independently override decisions made by ChatGPT or the Project Owner.

### Claude Idea Analyst

- Evaluates proposals for feasibility, player value, risks, dependencies, and scope.
- May challenge a design with evidence and alternatives.
- Must label recommendations separately from approved decisions.

### Claude Idea Manager

- Maintains the backlog, feature registry, documentation links, and decision log updates.
- Ensures the latest approved specification is discoverable.
- Tracks status and ownership of features.

### Claude Builder / Engineering Agents

- Implement approved specifications.
- Explain technical deviations before making material changes.
- Test code and report actual results, limitations, and unresolved issues.

## 2. Mandatory workflow for every feature

### Stage 1 — Intake

Assistant Manager identifies the feature ID, current status, relevant documents, dependencies, and requested deliverable.

### Stage 2 — Read and restate

The assigned agent reads the relevant approved documents and returns a concise understanding of:

1. Player-facing purpose.
2. Required behavior.
3. Rules and constraints.
4. Technical systems involved.
5. Dependencies.
6. Acceptance criteria.
7. Open questions and risks.

Do not begin implementation if a material product rule is ambiguous or contradictory.

### Stage 3 — Plan

Provide an implementation plan with files/modules likely to change, test plan, performance considerations, and rollback strategy where appropriate.

### Stage 4 — Approval gate

ChatGPT, as Product Director under DR-011, approves the plan when it changes core experience, data model, economy, ecological rules, persistence, security, or architecture. The Project Owner approves the plan when it changes the core vision, incurs costs, changes ownership, or involves a major action that cannot be undone. Routine implementation details may proceed within an approved specification.

### Stage 5 — Implementation

Build in small, reviewable changes. Avoid bundling unrelated systems into a single task.

### Stage 6 — Verification

Report:
- What was implemented.
- Files created/modified.
- Automated or manual tests performed.
- Actual test results.
- Known issues and limitations.
- Whether each acceptance criterion passed.

Do not mark the feature `VERIFIED` without evidence from Roblox Studio or an appropriate test environment.

### Stage 7 — Documentation and merge

Update relevant documentation, feature status, and decision log. Keep a coherent commit or pull request history. Pull requests are reviewed, approved, and merged by ChatGPT under DR-011.

## 3. Required task brief template

```text
FEATURE ID:
FEATURE NAME:
CURRENT STATUS:
SOURCE SPECIFICATION:
PLAYER VALUE:
REQUIRED BEHAVIOR:
NON-NEGOTIABLE RULES:
OUT OF SCOPE:
DEPENDENCIES:
ACCEPTANCE CRITERIA:
DELIVERABLES:
TEST REQUIREMENTS:
OPEN QUESTIONS:
```

## 4. Required implementation report template

```text
FEATURE ID:
IMPLEMENTATION SUMMARY:
FILES CREATED:
FILES MODIFIED:
ARCHITECTURE / DATA CHANGES:
TESTS RUN:
TEST RESULTS:
ACCEPTANCE CRITERIA RESULTS:
KNOWN ISSUES:
PERFORMANCE NOTES:
SECURITY / EXPLOIT NOTES:
DOCUMENTATION UPDATED:
RECOMMENDED NEXT STEP:
```

## 5. Change control

If an agent discovers a better technical approach that changes player behavior or design assumptions, it must:

1. Stop before making the material change.
2. Explain the conflict or limitation.
3. Present at least one alternative where practical.
4. State costs and consequences.
5. Wait for a decision from ChatGPT under DR-011, or from the Project Owner for matters excluded from the mandate.

If an agent instruction conflicts with a ChatGPT decision, the conflicting change stops and is reported for resolution.

A technical implementation may improve internal code without approval only if player-visible behavior and approved constraints remain unchanged.

## 6. Communication between ChatGPT and Claude

There is no assumed direct conversation or shared memory between the two assistants. The Project Bible, task briefs, pull requests, and implementation reports are the bridge.

When the Project Owner brings a Claude report or code changes to ChatGPT, include the feature ID and relevant document/version so the review can be grounded in the same specification. Under DR-011, the Claude Assistant Manager reports progress to ChatGPT and sends periodic reports to the Project Owner.

## 7. Engineering guardrails

- Prefer server-authoritative validation for currency, inventory, placement, animal state changes, and purchases.
- Treat client input as untrusted.
- Keep shared configuration and data schemas explicit.
- Avoid per-frame expensive logic for every animal.
- Use distance/visibility-based simulation detail where appropriate.
- Make persistence resilient to retries, server shutdowns, and partial failures.
- Do not store transient animation state as if it were durable animal data.
- Document assumptions about Roblox services and APIs.

## 8. Definition of done

A feature is complete only when it meets its acceptance criteria, has been tested, has no unresolved critical defects, has documentation updated, and has been accepted by ChatGPT under DR-011 (or by the Project Owner for matters excluded from the mandate). Code generation alone is not completion.

## Changelog

| Date | Version | Section | Change | Reason |
|---|---|---|---|---|
| 2026-12-10 | 2.0.0 | Header; §1; §2 Stages 4 and 7; §5; §6; §8 | Status label set to APPROVED after the mandate update. Roles, approval gate, merge, change control, reporting, and definition of done follow the Product Director mandate. Conflict rule added. | DR-011, DR-013 |
| 2026-12-10 | 1.0.0 | All | Initial workflow baseline | — |
