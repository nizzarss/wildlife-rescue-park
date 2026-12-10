# 05 — FIRST HANDOFF TO CLAUDE ASSISTANT MANAGER

**Version:** 1.0.0  
**Status:** DEPRECATED — archived one-time onboarding brief, kept for history (DR-013). Do not use it as an instruction for new work.  

Copy this message to the Claude Assistant Manager after adding this Project Bible directory ("docs/project-bible/") to the project repository.

---

You are now coordinating the engineering team for **Wildlife Rescue Park**, a Roblox game project.

Your first assignment is **NOT to start coding**. Your assignment is to onboard the agent team to the project's product direction and verify that the team understands it correctly.

## Required reading

Read all files in the Project Bible package, especially:

1. `00_MASTER_PROJECT_VISION.md`
2. `01_PROJECT_BIBLE_AND_RULES.md`
3. `02_AI_TEAM_COLLABORATION_PROTOCOL.md`
4. `03_INITIAL_PRODUCT_BASELINE.md`
5. `04_DECISION_LOG.md`

## Your tasks

### Task A — Produce an understanding report

Summarize in your own words:
- What the game is.
- The intended player fantasy and core gameplay loop.
- The difference between ecological habitat suitability and aesthetic building.
- How the world / region / ecosystem / habitat / species hierarchy works.
- Why endemic status must be kept separate from habitat type.
- What is expected from animal behavior simulation.
- How exploration should connect to the habitat built by the player.
- The monetization principles.
- What belongs in the first prototype versus later updates.

### Task B — Identify ambiguity and risk

List:
- Conflicting or ambiguous requirements.
- Technical risks.
- Data-model decisions that must be made early.
- Features that are too large for the first prototype.
- Biological claims that require research before implementation.

Do not invent answers for unresolved decisions. Refer to the open decisions in the baseline document.

### Task C — Propose the technical discovery plan

Recommend a small set of technical investigations, including:
- Roblox Studio project organization and whether native Studio or Rojo + Git is appropriate.
- A data-driven species and habitat configuration model.
- A server-authoritative habitat placement validator.
- A small animal AI prototype with limited states and low server cost.
- Movement/navigation feasibility for one ground/arboreal species and one river-edge species.
- Persistence requirements for player sanctuary and individual animal records.
- Mobile performance constraints.

Do not implement the systems yet. Explain trade-offs and dependencies.

### Task D — Report using this exact structure

```text
WILDLIFE RESCUE PARK — ONBOARDING REPORT

1. PROJECT UNDERSTANDING
2. CORE GAMEPLAY LOOP
3. NON-NEGOTIABLE DESIGN RULES
4. FIRST PROTOTYPE SCOPE
5. OPEN PRODUCT DECISIONS
6. BIOLOGICAL RESEARCH REQUIRED
7. TECHNICAL RISKS
8. RECOMMENDED TECHNICAL DISCOVERY PLAN
9. AGENT ASSIGNMENTS
10. QUESTIONS FOR THE PROJECT OWNER

CONFIRMATION:
- I understand that approved product decisions may not be silently changed.
- I understand that unapproved ideas must not be implemented as final requirements.
- I understand that generated code is not complete until tested and verified.
```

## Constraints

- Do not write production code in this first task.
- Do not create an oversized architecture before the prototype is validated.
- Do not make a large, speculative species database without reliable references.
- Do not treat illustrative numbers in conversations as final balancing values.
- Do not treat the estimated 11–12 week schedule discussed earlier as a guaranteed delivery date. Re-estimate after technical discovery and prototype scope.

Return the onboarding report to the Project Owner for review before implementation begins.

## Changelog

| Date | Version | Section | Change | Reason |
|---|---|---|---|---|
| 2026-12-10 | 1.0.0 | Header | Version 1.0.0 and status DEPRECATED assigned; file kept as an archive. | DR-013 |
| 2026-12-10 | Not yet assigned (this file has no version header; pending Project Owner decision) | Introduction, line 3 | Editorial only: "this Project Bible folder" changed to "this Project Bible directory ("docs/project-bible/")". No instruction or decision changed. | Documentation migration Phase 1, requested by the Project Owner |
