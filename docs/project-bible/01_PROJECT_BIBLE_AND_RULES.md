# 01 — PROJECT BIBLE, DESIGN RULES & TERMINOLOGY

**Version:** 2.1.0  
**Status:** APPROVED  

## 1. Authority and source of truth

The Project Owner holds the highest decision authority and may change or revoke the Product Director mandate at any time. Under DR-011, ChatGPT acts as Product Director: it makes operational, product design, documentation, and technical decisions, and reviews, approves, and merges pull requests that pass review, within the limits of that mandate. Changing the core vision, incurring costs, changing ownership, or taking a major action that cannot be undone requires Project Owner approval. Claude agents act as the analysis and engineering team.

The latest approved files in the project repository are the source of truth. Chat history is useful context, but it does not override an approved specification or decision log.

## 2. Requirement status definitions

| Status | Meaning | Engineering action |
|---|---|---|
| PROPOSED | Idea under consideration | Do not implement; analyze only |
| APPROVED | Direction accepted | Prepare detail/specification |
| SPECIFIED | Requirements and acceptance criteria are written | May plan implementation |
| IMPLEMENTED | Work has been produced | Test; do not assume accepted |
| VERIFIED | Tested against acceptance criteria and approved | May be treated as complete |
| DEPRECATED | Replaced or removed | Do not use for new work |

**Review status for documents and pull requests (DR-012).** `UNDER_REVIEW` marks a document or change that is in an open pull request awaiting review. It applies only to documents and pull requests and is never used as a feature status. Feature statuses are only those in the table above.

Every meaningful feature must have an ID and status. Suggested ID prefixes: `CORE`, `WORLD`, `HAB`, `SPEC`, `AI`, `ANIM`, `LIFE`, `BREED`, `EXP`, `BUILD`, `ECON`, `MON`, `UI`, `TECH`, `LIVE`.

## 3. Product decision rules

1. Do not silently alter an approved gameplay rule.
2. If technical implementation requires a design compromise, present options and trade-offs to ChatGPT as Product Director (DR-011). Compromises that touch matters reserved for the Project Owner in DR-011 (core vision, costs, ownership, or major actions that cannot be undone) go to the Project Owner.
3. A technical suggestion is not automatically a product decision.
4. A biological claim must be supported by a reliable source before being used as a hard gameplay rule.
5. Clearly separate real-world biology from simplified game mechanics.
6. Do not add a new feature to MVP without checking scope and dependencies.
7. Record important changes in `04_DECISION_LOG.md`.

## 4. Biological accuracy rules

- Use the correct species and subspecies names where known.
- Distinguish species endemic to a region from species merely found there.
- A species may use multiple habitats; do not force a one-species/one-habitat mapping.
- Endemic status describes geographic range, not habitat type.
- Terrestrial, aquatic, and transitional/wetland are useful broad groupings, but real ecosystems overlap.
- Do not infer exact diet, activity times, group structures, gestation, incubation, maturity, or reproduction rules from appearance.
- Add source references, date accessed, and confidence notes to the species database.
- If a fact is uncertain, mark it `RESEARCH NEEDED` rather than inventing a rule.
- Gameplay simplifications must be labeled as such.

## 5. Habitat compatibility model — conceptual baseline

A habitat's suitability may consider:

- Geographic region / native range.
- Ecosystem and habitat association.
- Water type and access, where relevant.
- Climate / temperature range, where relevant.
- Terrain, substrate, canopy, vegetation, or cover.
- Available space and connected movement area.
- Food and enrichment availability.
- Shelter, nesting, roosting, or resting requirements.
- Social and population requirements.

The placement validator should distinguish:

- **Hard compatibility rules:** conditions that must be satisfied before placement.
- **Habitat quality factors:** conditions that improve welfare or suitability after placement.

The exact factors and thresholds are species-specific and must be researched and specified. A single universal habitat score is not sufficient by itself.

## 6. Animal individual and lifecycle terminology

Each animal individual should eventually have a stable ID and a persistent profile. Candidate attributes include species ID, sex representation, age, life stage, origin, health, welfare needs, family links, and behavior variation.

Sex representation must support `Male`, `Female`, and `Unknown` where appropriate, plus species-specific reproductive biology when needed. Do not assume every species follows the same reproductive model.

Possible life stages include egg / embryo where relevant, infant / baby, juvenile, subadult, adult, and senior. Actual stages differ by species and will be specified per species.

Breeding and genetics are later systems. The game must not enable close-relative breeding by default. Parentage tracking and population capacity should be designed before a full breeding feature ships.

## 7. Animal behavior rules

The behavior system should combine shared technical architecture with species-specific profiles.

Shared needs may include hunger, energy, health, social need, awareness, and stress. These are game simulation variables, not medical diagnoses.

Behavior categories may include locomotion, foraging, feeding, drinking, resting, sleeping, grooming, social interaction, parenting, exploration, alert response, and species signature behaviors.

Rules:
- Behavior selection must respect species profile, life stage, environment, and current needs.
- Personality parameters may influence preferences, but cannot override essential needs.
- Animals must be able to retreat to quiet areas.
- Avoid making every individual perform the same synchronized action.
- Off-screen simulation may be simplified for performance, but persisted state and visible behavior must remain coherent.
- Species-specific locomotion may require different navigation systems (ground, arboreal/canopy, water, flight, or mixed modes).

## 8. Exploration and construction rules

Players should be able to explore their own sanctuary. Routes and vehicles must be appropriate to the habitat and must not freely pass through restricted animal refuge zones.

Nature-trail components may include paths, boardwalks, bridges, docks, observation decks, signs, lighting, and rest areas. The first release should use a limited modular placement set and clear placement rules.

## 9. Economy and monetization rules

- Keep the first economy simple.
- Core habitat compatibility and animal welfare should not be paywalled.
- Do not sell essential species or guaranteed breeding outcomes for Robux.
- Prefer cosmetics, personalization, optional convenience, and optional content.
- Avoid introducing paid random rewards in the initial release.
- Validate all purchases server-side and grant entitlements idempotently.
- Pricing, regional pricing, creator revenue, and platform policy must be rechecked against current Roblox documentation during implementation.

## 10. Player experience and accessibility

- New players should understand the first objective quickly.
- Use clear reasons when placement or actions are blocked.
- Provide readable UI on mobile and desktop.
- Avoid excessive simultaneous meters and currencies.
- Use English and Bahasa Indonesia as initial localization targets.
- Important information must not rely on color alone.

## 11. Documentation change format

For each material update, include:

- Document title and version.
- Status.
- Summary of changes.
- Reason for change.
- Dependencies and affected systems.
- Decision-log entry ID.

## Changelog

| Date | Version | Section | Change | Reason |
|---|---|---|---|---|
| 2026-12-10 | 2.1.0 | §3 | Rule 2 sends design trade-offs to ChatGPT as Product Director, and to the Project Owner only for matters reserved in DR-011. Completes the DR-011 alignment that 2.0.0 missed in §3; no other rule changed. | DR-011; Product Director review comment on PR #4 |
| 2026-12-10 | 2.0.0 | Header; §1; §2 | Status label set to APPROVED. §1 states the Product Director mandate and its limits. §2 adds `UNDER_REVIEW` as a review status for documents and pull requests only. | DR-011, DR-012, DR-013 |
| 2026-12-10 | 1.0.0 | All | Initial baseline | — |
