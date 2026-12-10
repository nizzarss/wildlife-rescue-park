# 03 — INITIAL PRODUCT BASELINE

**Version:** 1.0.0  
**Status:** MIXED — approved directions and proposed implementation details are labeled below  

This file summarizes the current product baseline. It is not a replacement for detailed feature specifications.

## 1. Approved product directions

| ID | Direction | Status | Notes |
|---|---|---|---|
| CORE-001 | Global and Indonesian audiences are both targets | APPROVED | Use English and Bahasa Indonesia as initial languages |
| CORE-002 | Start small and expand over time | APPROVED | Vertical slice first; avoid building all regions at launch |
| CORE-003 | Primary genre is simulation | APPROVED | Collection, habitat building/tycoon, exploration, social features support it |
| WORLD-001 | Use terrestrial, aquatic, and transitional/wetland groupings | APPROVED | Taxonomy must allow overlap and multi-habitat species |
| HAB-001 | Animals must not be placed in arbitrary incompatible habitats | APPROVED | Implement species-specific compatibility checks |
| HAB-002 | Players can build attractive habitats and explore their own park | APPROVED | Include routes, observation areas, and appropriate transport |
| SPEC-001 | Species require individual profiles and correct habitat associations | APPROVED | Endemic status must be separate from habitat type |
| AI-001 | Animals need species-specific movement and behaviors | APPROVED | Shared AI framework, different behavior profiles |
| LIFE-001 | Animals have individual identity, sex/lifecycle data, and family relationships | APPROVED DIRECTION | Detailed fields and species-specific reproductive rules still need specification |
| BREED-001 | Conservation breeding/population management is desired | APPROVED DIRECTION | Full gameplay implementation is deferred beyond first prototype |
| EXP-001 | Exploration methods should match ecosystems | APPROVED | First slice prioritizes walking and a simple river craft |
| ECON-001 | Optional fair Robux monetization is part of the product | APPROVED DIRECTION | Exact products and prices are not approved |

## 2. Current working concept

**Wildlife Rescue Park** is a working title. The first region candidate is Borneo, using tropical rainforest connected to river and wetland environments. The player builds a small sanctuary, rescues or receives animals through a conservation-themed loop, provides suitable habitats, observes their behavior, and expands the park.

The exact public title, visual identity, narrative framing, and acquisition method for animals remain open decisions.

## 3. Habitat taxonomy baseline

### Broad groupings

- **Terrestrial:** tropical rainforest, temperate forest, savanna/grassland, desert, tundra, mountain and other land ecosystems.
- **Aquatic:** freshwater (rivers, lakes, freshwater wetlands), marine/saltwater (coral reefs, open ocean, deep sea, seagrass meadows), and other aquatic zones.
- **Transitional / Wetland:** mangrove, estuary, salt marsh, coastal lagoon, peat swamp, and other land-water interfaces.

These are broad design categories. The actual ecosystem model must allow nested and overlapping associations.

### Habitat compatibility factors

Candidate factors include geographic range, ecosystem type, water type, climate, terrain, vegetation, canopy, shelter, area, food, enrichment, movement space, and social needs. Each species profile must state which factors are hard requirements and which affect habitat quality.

## 4. First-region candidate: Borneo

Candidate subhabitats for the first region:

1. Lowland tropical rainforest.
2. Riverine forest / freshwater river corridor.
3. Wetland zone, with peat-swamp or mangrove treatment selected according to map scope and research.

Do not assume all these environments must be included in the first public release. The prototype can represent a compact forest-and-river slice first.

### Candidate species roster

| Species | Role in prototype | Notes |
|---|---|---|
| Bornean orangutan | First arboreal flagship | Tests climbing, foraging, nest/rest behavior, mother-young relationship |
| Proboscis monkey (bekantan) | First river-edge/social flagship | Tests group behavior, branch movement, feeding, riverbank observation |
| Malayan sun bear | Candidate expansion species | Tests terrestrial movement, climbing, foraging |
| Rhinoceros hornbill | Candidate expansion species | Tests flight, perching, fruit feeding |
| Bornean elephant | Later candidate | Large-space and group-following requirements make it more demanding |
| Malayan tapir | Later candidate | Tests crepuscular/nocturnal behavior and water interaction |

This is a candidate roster, not a final zoological database. Scientific names, distribution, endemic status, legal/conservation notes, natural history, and habitat details must be validated using reliable references before implementation.

## 5. Animal systems baseline

### Individual data

Candidate individual fields:

- `animalId`
- `speciesId`
- `sex` (species-appropriate value; may include Unknown)
- `age` or age band
- `lifeStage`
- `healthState`
- `welfareState`
- `originRegion`
- `parentIds` / family links, when known
- `behaviorProfileId`
- `habitatAssignmentId`

Exact data schema is not yet specified. Do not store derived transient animation states as permanent profile data.

### Animal behavior

Candidate shared needs: hunger, energy, health, social need, awareness, and stress. Candidate behaviors: locomotion, foraging, feeding, drinking, resting, sleeping, grooming, socializing, parenting, exploration, alert response, and species-specific signature behavior.

Behavior must be data-driven by species and life stage. Individual variation may adjust activity tendencies but may not override essential welfare needs.

### Movement categories

- Ground navigation.
- Arboreal / canopy navigation.
- Surface or underwater navigation.
- Flight navigation.
- Mixed-mode navigation for species using more than one.

A single generic pathfinding solution is not expected to handle every movement type accurately.

### Reproduction and population

The long-term direction includes species-specific reproduction (live birth, egg laying, or other species-specific strategies), age stages, family trees, population capacity, and responsible conservation breeding. Exact gestation/incubation timings, maturity, compatibility, and genetics are not specified. Do not implement a universal breeding timer or universal male/female rule for every species.

## 6. Exploration baseline

First-slice priorities:

- Walkable paths through a compact habitat.
- A small river section with a simple canoe or boat route.
- One dock / embark point.
- A few observation points.
- Wildlife journal or basic observation/photo discovery.

Later systems may add canopy walkways, bridges, ranger carts, safari vehicles, mountain trails, diving, submersibles, snow vehicles, and other region-specific exploration.

Player routes must not force visitors through restricted animal refuge space. Animals must have quiet retreat zones.

## 7. Sanctuary building baseline

The player builds habitat zones using modular pieces. Candidate elements include terrain shaping, vegetation, water, shelter, feeding/enrichment props, paths, boardwalks, docks, bridges, observation decks, signs, and lighting.

Building has two separate outcomes:

- **Ecological suitability:** whether the animal can be placed and maintained in the habitat.
- **Aesthetic quality:** how attractive and personalized the sanctuary looks.

Aesthetic objects should not automatically satisfy ecological requirements unless explicitly configured to do so.

## 8. Progression and economy baseline

Candidate progression layers:

- Ranger level.
- Sanctuary level.
- Species discovery journal.
- Equipment unlocks.
- Habitat and facility expansion.

Candidate currencies:

- Coins for general construction and upgrades.
- Research Points for selected research/discovery unlocks.

Exact level curves, earning rates, prices, and capacity formulas are unapproved and must be playtested.

## 9. Monetization baseline

Potential products: VIP cosmetics, ranger outfits, boat skins, park themes, decorative bundles, saved layouts, private servers, and later seasonal content. Convenience boosts may be considered only after the base progression is balanced.

Do not make core animal placement, species welfare, or normal progression Robux-exclusive. Do not sell endangered animals or guaranteed rare offspring. Avoid paid random rewards in the initial plan.

## 10. Staged scope

### Stage A — Prototype / vertical slice

Goal: prove one compact forest-and-river environment is enjoyable.

- One compact map slice.
- One buildable habitat zone.
- Two flagship species: orangutan and bekantan (subject to final research/specification).
- Basic habitat compatibility checks.
- A small set of distinct behavior states and locomotion.
- Player walking and a simple canoe/boat route.
- Basic observation/discovery interaction.
- Save/load proof of concept.

### Stage B — MVP / limited public test

Candidate scope, subject to prototype results:

- One Borneo region.
- Up to three subhabitat zones.
- Four carefully selected species.
- Modular habitat building.
- Habitat suitability and welfare feedback.
- Basic sanctuary income and progression.
- Basic nature trails and river exploration.
- English and Bahasa Indonesia UI.
- Persistent player progress.
- Small-server multiplayer test.
- Minimal optional monetization after core balance is tested.

### Stage C — Post-MVP

Potential additions: more species, more habitat zones, richer routines, family tree, species-specific breeding, population management, expanded exploration methods, visitor systems, more regions, seasonal content, and advanced multiplayer.

## 11. Explicitly out of scope for first prototype

- Full global world map.
- All ecosystem types.
- Large animal roster.
- Full genetic simulation.
- Animal trading.
- Complex breeding for every species.
- Full visitor economy and advanced park management.
- Every transport type.
- Deep-sea gameplay.
- Large-scale co-op expeditions.
- Complex subscriptions or seasonal monetization.

## 12. Open decisions

These must be resolved before detailed implementation:

1. Final title and brand identity.
2. Player-world model: separate personal sanctuary instances, personal plots in a shared world, or another structure.
3. Exact first map boundaries and included subhabitats.
4. Final four MVP species, backed by research and production cost.
5. Whether animals are primarily rescued through field missions, transferred into the sanctuary, discovered, or a combination.
6. Exact building placement model (grid, snap sockets, free placement, or hybrid).
7. Exact server capacity and persistence model.
8. Exact economy, progression curve, and monetization catalog.
9. Technical workflow: native Studio, Rojo + Git, or hybrid.
10. Animation production pipeline and rig standard.
