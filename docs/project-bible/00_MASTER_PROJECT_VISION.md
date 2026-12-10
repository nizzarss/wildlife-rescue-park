# 00 — MASTER PROJECT VISION

**Version:** 1.0.1  
**Status:** APPROVED  
**Last updated:** 2026-12-10  
**Working title:** Wildlife Rescue Park  

## 1. One-sentence vision

Create a welcoming, living-wildlife conservation simulation on Roblox where players build ecologically suitable habitats, care for individual animals, discover wildlife through exploration, and grow a sanctuary that feels alive—not merely a collection of decorative enclosures.

## 2. Product promise

The player is a sanctuary builder and wildlife caretaker. They should be able to:

1. Design a beautiful sanctuary using habitat pieces that serve ecological purposes.
2. Place animals only in environments compatible with their species and needs.
3. Observe animals behaving in species-appropriate ways throughout the day.
4. Explore the sanctuary they created by foot, canoe, boardwalk, observation routes, and other habitat-appropriate methods.
5. Learn about species, native regions, habitat associations, and conservation through a playful discovery system.
6. Progress from a small reserve into a larger, multi-ecosystem conservation park.
7. Visit and share their sanctuary with other players.

## 3. Product positioning

**Primary genre:** Simulation  
**Supporting genres:** Habitat Building / Tycoon, Collection, Exploration, Light Social Multiplayer  
**Business model:** Free-to-play, with optional and fair Robux monetization  
**Initial audiences:** Roblox players in Indonesia and the global Roblox audience  
**Initial languages:** English and Bahasa Indonesia  
**Initial platform priority:** Mobile and desktop support; UI and controls must be designed for both.

The game must be understandable to a new player quickly, while offering enough systems and discovery to support longer-term play.

## 4. Core design pillars

### Pillar A — Ecological habitat building

Habitats are functional ecosystems, not interchangeable display cages. Each species has one or more compatible habitat associations and a set of environmental requirements. The game checks compatibility before placement and explains why an unsuitable placement is blocked.

### Pillar B — Living animal behavior

Animals are individual simulated characters. Their routines, locomotion, feeding, resting, social behavior, parenting, and environmental responses vary by species and life stage. Reuse of shared technical systems is allowed; reuse of inaccurate species behavior is not.

### Pillar C — Exploration is part of the reward

Players should enjoy moving through the sanctuary they built. Each environment supports suitable exploration routes and transport, such as walking trails, elevated boardwalks, canopy walkways, observation decks, canoes, and later habitat-specific vehicles or underwater exploration.

### Pillar D — Conservation-minded management

The player manages animal welfare, habitat suitability, population capacity, and later carefully designed conservation breeding. The game should not frame wildlife as disposable commodities or reward careless overpopulation.

### Pillar E — Long-term growth without an oversized launch

The architecture should support many regions and ecosystems, but the first release must be intentionally small. A focused, polished vertical slice is more important than a large map filled with unfinished systems.

### Pillar F — Social play without making it mandatory

Players can visit, observe, photograph, and appreciate other sanctuaries. A player should still enjoy their own sanctuary when the server is quiet.

## 5. Core gameplay loop

**Explore → Discover / Rescue → Care → Build habitat → Observe / Photograph → Earn progression rewards → Improve and expand → Explore again.**

The loop should create satisfying progress in a short session while offering deeper goals over multiple sessions.

## 6. World structure

The long-term game uses a scalable world taxonomy:

**World / Continent → Region → Ecosystem class → Habitat / Subhabitat → Player-built habitat zone → Species and individual animals.**

The major ecological groupings are:

- **Terrestrial:** forests, grasslands and savannas, deserts, tundra, mountains, and other land ecosystems.
- **Aquatic:** freshwater, marine/saltwater, and their sub-environments such as rivers, lakes, wetlands, coral reefs, seagrass meadows, open ocean, and deep sea.
- **Transitional / Wetland:** mangroves, estuaries, salt marshes, coastal lagoons, and other areas connecting land and water.

These are organizational groupings, not mutually exclusive boxes. Some species use multiple ecosystem types and habitat zones. Endemic status is a geographic distribution attribute, not a habitat category.

## 7. Initial world direction

**First region candidate:** Borneo.  
**First environment direction:** tropical rainforest and connected freshwater / wetland environments.  
**Reason:** This provides a distinctive starting identity and allows the first prototype to test terrestrial, arboreal, and river-based systems in a coherent region.

Borneo is an initial production focus, not a claim that the game will only contain Indonesian or Southeast Asian wildlife. Future regions may include other parts of Asia, Africa, polar regions, and additional global ecosystems after the core systems are proven.

## 8. Animal systems vision

Every species should eventually have a structured species profile containing:

- Scientific and common names.
- Native range and endemic / regional status, where verified.
- Habitat associations and environmental requirements.
- Diet and feeding behavior.
- Activity pattern and daily routine.
- Locomotion types.
- Social structure and interactions.
- Life stages and species-specific growth rules.
- Reproductive strategy, when implemented.
- Welfare and enrichment requirements.
- Animation and behavior requirements.
- Source references and confidence notes.

Each individual animal may have a unique ID, sex (or unknown / species-specific representation), age, life stage, health, needs, family links, and behavior variation. Individual personality parameters should modify tendencies without overriding biological needs.

## 9. Exploration vision

Exploration is designed around the ecosystem:

- Forest: walking paths, boardwalks, canopy routes, observation towers.
- Rivers and wetlands: canoes, small boats, docks, and waterside trails.
- Savanna: ranger vehicles and observation points.
- Mountains: hiking paths and, potentially, lifts.
- Marine environments: diving or underwater vehicles in later releases.
- Cold regions: habitat-appropriate trails and vehicles in later releases.

The first playable slice should prioritize walking and one simple river craft (such as a canoe) rather than building every transport type.

## 10. Progression and economy direction

The initial economy should remain understandable. Current proposed baseline:

- **Coins:** general construction, habitat pieces, and upgrades.
- **Research Points:** unlocks for equipment, discovery, and selected progression.

Progression may include Ranger Level, Sanctuary Level, species discovery, habitat development, and a Wildlife Discovery Journal. Exact formulas, prices, rewards, and level curves are not yet specified.

## 11. Monetization philosophy

The game is free-to-play. Purchases should add expression, convenience, or optional content without making the core experience unfair or incomplete.

Preferred directions:

- Cosmetic ranger outfits, animal observation tools' appearances, boat skins, decorations, park themes, and visual effects.
- Optional saved layouts or building convenience, provided this does not break balance.
- Carefully priced optional boosts only after progression has been tested.
- Private servers and later seasonal content, if supported by retention and production capacity.

Do not sell endangered animals, guaranteed rare offspring, breeding outcomes, or essential habitat compatibility as Robux-exclusive advantages. Avoid paid random-item mechanics in the initial design. Monetization prices and regional pricing strategy require later validation.

## 12. Quality bar

A feature is not complete merely because it works once. It must be:

- Understandable to a new player.
- Consistent with the Project Bible.
- Appropriate for mobile and desktop where applicable.
- Safe against common client-side exploit patterns.
- Efficient enough for a multiplayer Roblox server.
- Tested in Roblox Studio.
- Documented with known limitations.

## 13. Non-goals for the first release

The first release is not intended to be:

- A full open-world MMO.
- A realistic veterinary or wildlife management simulator.
- A detailed genetic science simulator.
- A trading economy for animals.
- A game with every biome and hundreds of species.
- A combat or hunting game.
- A game where players must pay Robux to progress normally.

## 14. Product success definition

The first milestone is not a particular player-count promise. It is a stable, enjoyable vertical slice in which players can build a small compatible habitat, observe at least two species behaving distinctly, explore the space, save progress, and understand why they would return.

After playtesting, evaluate onboarding completion, D1/D7 retention, session length, habitat completion, animal observation, crashes/errors, and player feedback before expanding scope.

## Changelog

| Date | Version | Section | Change | Reason |
|---|---|---|---|---|
| 2026-12-10 | 1.0.1 | Header | Status label "APPROVED BASELINE" normalized to APPROVED. Vision content unchanged. | DR-013 |
| 2026-12-10 | 1.0.0 | All | Initial baseline | — |
