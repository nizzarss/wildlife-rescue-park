# WILDLIFE RESCUE PARK — PRODUCT BIBLE

**Document ID:** WRP-PB-001  
**Version:** 1.2  
**Last updated:** 12 December 2026  
**Status:** Living source of truth — approved product direction, requirements, implementation guidance, and change history  
**Project repository:** https://github.com/nizzarss/wildlife-rescue-park

> This document is the shared source of truth for the Project Owner, Product Director, Claude Assistant Manager, and development agents. Read it before proposing or implementing gameplay, map, UI, camera, building, habitat, rescue, or progression changes.

---

## 0. How to use this document

### Authority and precedence
1. The **Project Owner (PO)** is the highest product authority.
2. The **Product Director** is authorized to make routine product and implementation decisions within the approved vision, report decisions and risks, and coordinate/review bounded work.
3. **Claude Assistant Manager and development agents** research, document, and implement only within an approved scope. They must report assumptions, evidence, limitations, and changes.
4. This Product Bible records the current approved direction. A newer explicit PO decision supersedes an older one. Do not silently reinterpret or reverse an approved decision.
5. If a new request conflicts with this document, flag the conflict and explain the impact before changing the source of truth. Do not invent PO approval.
6. Always distinguish **APPROVED** decisions from **RECOMMENDED / NOT YET LOCKED** implementation details and **OPEN QUESTIONS**.

### Status labels
- **APPROVED:** explicitly selected or accepted by the PO.
- **DIRECTOR GUIDANCE:** implementation direction derived from approved decisions; may be refined without changing the product vision.
- **RECOMMENDED:** strong recommendation, but not a separately locked PO decision.
- **OPEN:** still requires product exploration or a later decision.

### 0.1 Living-document mandate — PO DIRECTIVE (APPROVED)

This Product Bible is not a one-time summary. It is the **living, canonical source of truth** for the foundations and evolving design of Wildlife Rescue Park. It must be maintained throughout the project's life and updated whenever the PO approves a product decision, clarifies an existing requirement, changes scope, or authorizes a meaningful design revision.

The document must progressively cover the full game, in sufficient detail for a new Product Director, Claude Assistant Manager, designer, programmer, or content creator to understand the product without reconstructing intent from old chat messages.

**No approved product instruction is considered durably documented until the relevant Product Bible section and decision/change history have been updated.** If an update cannot be completed in the repository during the same work session, explicitly report the gap and keep a clearly labeled pending-documentation item. Never claim a document update or repository change that has not been verified.

### 0.2 Canonical-source rules

1. The canonical document is maintained in the project repository at `docs/product/WILDLIFE_RESCUE_PARK_PRODUCT_BIBLE.md`.
2. Downloaded copies, chat summaries, generated illustrations, and Claude context are secondary copies. When they differ, the canonical repository version wins unless the PO explicitly declares a newer decision that has not yet been incorporated; in that case, update the repository document promptly.
3. Claude and every development agent must read the current canonical version before planning or implementing work that affects the game.
4. The Product Director is responsible for keeping product decisions and requirements consistent across conversations and reporting completed updates to the PO.
5. Claude may propose edits and prepare documentation changes, but must not silently alter an APPROVED PO decision. Any ambiguity or contradiction must be raised with the Product Director.
6. The Product Bible may grow substantially. Keep one canonical master document and use clearly numbered sections and appendices. If a technical subsystem eventually needs a separate, detailed specification, the master document must still contain its purpose, status, authoritative path, version, dependencies, and summary. There must never be competing undocumented sources of truth.
7. Do not fill unknown details with invented assumptions. Record them as `OPEN`, explain what is unknown, and identify the evidence or decision needed to close them.

### 0.3 Required update workflow

Whenever the PO gives a new game instruction, the Product Director / documentation owner must:

1. **Classify the instruction:** approved decision, clarification, requirement, change request, proposal, rejected option, or out-of-scope conversation.
2. **Resolve its scope:** identify the affected systems, dependencies, risks, player experience, UI, map, data, technical work, and existing decision IDs.
3. **Check conflicts:** compare with existing APPROVED decisions. Do not silently overwrite or reinterpret prior decisions.
4. **Update the actual specification:** write the requirement in the appropriate section with enough detail to guide implementation and testing.
5. **Update traceability:** add or revise the decision register, requirement IDs, change history, open questions, and cross-references as needed.
6. **Check downstream effects:** identify sections, diagrams, UI flows, maps, economy rules, species rules, camera behavior, save data, or agent instructions that also need updating.
7. **Version the document:** increment the version, update the date, and explain the change in the revision history.
8. **Verify consistency:** ensure the table of contents/headings, status labels, decision IDs, requirement IDs, and references agree.
9. **Publish and report:** update the canonical repository file through the project's documented Git workflow, verify the resulting commit/PR, and tell the PO exactly what changed. If only a downloadable draft was produced, say so plainly.

### 0.4 Instruction interpretation and retention

- A clear PO instruction that approves or changes game design must be documented; do not require the PO to repeat it later.
- A brainstorm, question, hypothetical, or assistant recommendation is not automatically an approved decision. Mark it `PROPOSED` or `OPEN` until accepted.
- When the PO corrects a misunderstanding, update the relevant requirement and record the correction so the same mistake is not reintroduced.
- Superseded requirements must remain traceable with a `SUPERSEDED` status and a link to the replacing decision. Do not erase history or make it look as though the earlier decision never existed.
- Rejected proposals may be retained briefly in the decision history when they explain an important trade-off, but must never be presented as current requirements.
- Preserve the PO's intended outcome, not merely the literal wording. Where interpretation could materially change gameplay, ask one focused question or present a clearly labeled recommendation rather than guessing.

### 0.5 Detail and evidence standard

As the design matures, each major system should document, where relevant:
- Purpose and player-facing value.
- Player journey and entry/exit conditions.
- Functional behavior and rules.
- UI states, controls, feedback, and accessibility needs.
- Data to be stored and persistence expectations.
- Interactions/dependencies with other systems.
- Edge cases, failure states, exploit risks, and recovery behavior.
- Performance and platform requirements (PC, mobile, and any supported controller path).
- Acceptance criteria and test cases.
- Current status, owner, evidence, and unresolved questions.

Descriptions must be detailed enough to prevent inconsistent interpretations, but must distinguish verified design from assumptions and unimplemented plans.

---

# 1. Product identity

**Name:** Wildlife Rescue Park  
**Genre:** Wildlife Conservation Simulator + Sanctuary Builder + Exploration  
**Platform:** Roblox  
**Player fantasy:** Build and manage a living wildlife sanctuary, create suitable habitats, rescue and rehabilitate wildlife, explore the natural world, and grow a respected conservation organization.

### Product promise
The player begins with a modest sanctuary and gradually develops it into a capable conservation center. They design the landscape and habitats, undertake rescue expeditions, care for animals, operate visitor and educational facilities, research species and conservation methods, and unlock additional biome content.

**The game is not a conventional zoo tycoon and not an animal-collecting shop simulator.** Wildlife welfare and conservation are the foundation. Building creativity, management, and exploration must all remain meaningful.

### Core gameplay pillars — APPROVED
The PO selected a balanced experience across all three:
1. **Management:** care for animals, maintain habitats and facilities, manage supplies and sanctuary operations.
2. **Creativity / Building:** shape the sanctuary, design biome areas, build habitats, place objects, and organize facilities.
3. **Exploration:** travel through the sanctuary and separate expedition maps, discover wildlife, and complete rescue activities.

No pillar should dominate so strongly that the other two become irrelevant.

---

# 2. Approved product decisions

The following are explicit PO decisions and must not be changed silently.

| ID | Decision | Approved direction |
|---|---|---|
| PD-001 | Sanctuary ownership | One main sanctuary with multiple biome zones unlocked over time. |
| PD-002 | Wildlife acquisition | Rescue is the primary route, supplemented by conservation transfers and partnerships. |
| PD-003 | Habitat building | Hybrid builder: limited free terrain shaping plus modular objects. |
| PD-004 | Gameplay focus | Management, creativity/building, and exploration are balanced. |
| PD-005 | Layout freedom | Players arrange the layout of their own sanctuary and choose where unlocked zones, habitats, buildings, paths, and facilities go within valid buildable land. |
| PD-006 | Compatibility validation | The game checks biome/object/animal suitability and shows clear valid, warning, or invalid feedback. |
| PD-007 | Camera model | Dual Camera System: avatar-following Exploration Mode and free-camera Build Mode. |
| PD-008 | Build camera views | Build Mode supports Overview, Design, and Precision camera views. |

### Non-negotiable design principles
- Players create their own sanctuary layout; there is no single mandatory facility arrangement.
- Unlocking a biome gives access to its content; it does **not** automatically construct the biome for the player.
- A biome or habitat should not be merely decorative. It must support meaningful animal-care and management systems.
- Animals are not ordinary shop inventory.
- Prevent harmful or biologically unsuitable placement, but do not unnecessarily restrict harmless creative choices.
- Generated map illustrations are **concept references only**. They are not a fixed layout, final map specification, or mandatory placement plan.

---

# 3. World and sanctuary structure

## 3.1 One sanctuary, expandable biome zones

The player owns and develops one main sanctuary. New biome zones are unlocked progressively as part of the same overall property.

Long-term biome content may include:
- Tropical rainforest.
- Freshwater river and lake ecosystems.
- Wetlands and peat swamp.
- Mangrove / brackish environments.
- Savanna / grassland.
- Mountain ecosystems.
- Other terrestrial and aquatic ecosystems as future content.

The exact unlock order, size, and number of zones are **OPEN**. The initial playable content should remain focused and achievable.

## 3.2 Player-authored spatial layout

The game provides an overall property and buildable areas. The player determines the arrangement inside those areas:
- Where each unlocked biome zone is located.
- Where individual animal habitats are located.
- Where the rehabilitation center, research center, administration, visitor facilities, shops, and recreation facilities are built.
- How visitor routes, staff routes, bridges, boardwalks, fences, and paths connect.
- Where terrain features, trees, plants, rocks, water features, shelters, enrichment objects, and decorations are placed.

Two players should be able to develop visibly different sanctuaries even when they have access to the same content.

### World constraints
Freedom is broad but bounded by:
- Property boundaries and unlocked buildable land.
- Build permissions and construction/resource costs.
- Physical placement rules, collisions, and supported terrain limits.
- Biome compatibility and ecological suitability.
- Animal welfare, carrying capacity, and safety.
- Practical pathfinding and access for players, staff, and visitors.
- Performance limits, especially on mobile devices.

Some authored natural features (for example a major river, ridge, or waterfall) may serve as world anchors when level design requires them. They must not force a single arrangement of all player facilities. The precise balance between editable and fixed terrain remains an implementation decision to validate.

## 3.3 Functional areas — not fixed coordinates

The sanctuary contains four functional components. They are categories of use, **not preassigned map positions**:

1. **Custom Ecosystem Area:** player-designed biome landscapes and natural environments.
2. **Animal Habitat Area:** protected spaces designed around species needs.
3. **Visitor & Recreation Area:** entrance, information, education, observation, paths, and nature-based visitor activities.
4. **Management & Research Center:** administration, rehabilitation, veterinary care, quarantine, research, storage, workshop, and staff operations.

Players may position and organize these areas freely within valid land. Do not hard-code concept-map positions as final coordinates.

## 3.4 Stage A world context — DIRECTOR GUIDANCE

The initial world context is Borneo-inspired lowland tropical rainforest and freshwater riverine forest. Initial example species:
- **Bornean orangutan:** arboreal; needs substantial climbing opportunities, trees/structures, shelter, feeding, enrichment, and suitable space. Do not reduce its habitat to a decorative cage.
- **Proboscis monkey / bekantan:** associated with riverine forest, group living, suitable vegetation, resting areas, and safe access to the relevant environment. Do not copy orangutan-specific behavior such as nest-building onto bekantan.

The two species are candidate initial content, not a promise that both must be completed before the first technical prototype is validated.

---

# 4. Building system — Habitat Builder

## 4.1 Building philosophy

Players should design habitats and landscapes rather than only purchase complete prebuilt cages. The game provides a usable collection of modular tools and objects while allowing limited terrain shaping.

### Two main states
- **Build Mode:** arrange terrain, objects, habitats, facilities, paths, boundaries, and decorations.
- **Management / Exploration Mode:** interact with the sanctuary, animals, facilities, missions, visitors, and the world.

## 4.2 Terrain shaping — APPROVED DIRECTION

Terrain sculpting is available but limited and performance-conscious. Potential controls include raising/lowering, smoothing, painting supported terrain materials, and shaping small slopes or banks. Exact brushes, ranges, and limits are **OPEN**.

## 4.3 Modular object categories — DIRECTOR GUIDANCE

- Terrain & Landscape.
- Trees & Vegetation.
- Rocks & Natural Structures.
- Water & Environment.
- Animal Shelters.
- Feeding & Enrichment.
- Fences & Boundaries.
- Paths, Bridges & Boardwalks.
- Visitor Facilities.
- Management / Research Facilities.

Objects should support placement, rotation, and supported elevation adjustment. Useful editor conveniences are recommended: undo/redo, duplicate, multi-select, grid snap, free placement, area selection, and reusable blueprints. These conveniences are implementation recommendations, not a reason to delay the first builder prototype.

## 4.4 Compatibility and placement validation — APPROVED

The system evaluates whether a biome, object, habitat, or animal assignment is valid.

### Three feedback states
- **Green — Valid / Suitable:** placement or assignment meets the required rules.
- **Yellow — Warning / Needs attention:** technically possible, but a non-critical need or quality condition is unmet. Explain how to improve it.
- **Red — Invalid / Blocked:** a hard rule is violated. Prevent the placement or assignment.

### Example rules
| Check | Example response |
|---|---|
| Build boundary | Outside owned/unlocked land → red / blocked |
| Physical collision | Object intersects an incompatible solid object → red, unless the object type explicitly permits it |
| Terrain support | Object cannot sit on the selected slope/surface → red or guidance to adjust terrain |
| Biome compatibility | Biome-specific content placed in an incompatible environment → warning or block according to severity |
| Vegetation | Plant does not suit the selected biome → warn or block if it breaks the biome rules |
| Animal suitability | Species assigned to a habitat that fails essential needs → red / assignment blocked |
| Habitat quality | Optional enrichment or comfort is missing → yellow / improvement advice |
| Capacity | Habitat exceeds safe capacity → red for additional animals |
| Visitor safety | Visitor route enters a protected or unsafe area → red / route blocked |

**Important distinction:** not every imperfection is a hard failure. Missing optional enrichment may create a warning; absence of essential welfare requirements must block animal assignment. Validation messages must tell players what is wrong and how to fix it, not merely say “Cannot Place.”

The exact biological rules and thresholds should be defined per species and validated against credible species knowledge during production.

---

# 5. Camera and control system

## 5.1 Dual Camera System — APPROVED

The game uses two camera modes because exploration and detailed construction require different viewpoints.

### A. Exploration Mode
- Third-person camera follows the Roblox avatar.
- The player moves through the world in a grounded, immersive way.
- Used for sanctuary exploration, animal observation, interactions, visitor facilities, and expedition gameplay.
- Preserve a comfortable avatar-relative camera and familiar Roblox movement.

### B. Build Mode
- Activating Build switches to a free camera independent of the avatar.
- Avatar position is preserved while building.
- Exiting Build returns to the avatar's previous location and Exploration Mode.
- Camera transition should feel like one continuous game world rather than two unrelated games.

## 5.2 Build Mode camera views — APPROVED DIRECTION

1. **Overview Camera:** high or top-down view for broad layout planning, zone organization, paths, and building placement.
2. **Design Camera:** angled / isometric-like view for composing structures, trees, terrain, and habitat arrangements.
3. **Precision Camera:** close view for detailed decoration and accurate positioning of smaller objects.

Build Mode must support zoom, orbit/rotation, pan/movement, and clear selection feedback. The exact keyboard, mouse, touch, and controller bindings are **OPEN** and must be designed for PC and mobile.

### Usability requirements
- Do not force players to build while walking their avatar around every object.
- Keep the build UI readable and avoid hiding the work area.
- Show placement preview and validation status before committing.
- Preserve avatar location when toggling modes.
- Provide an accessible exit/cancel path on PC and mobile.

---

# 6. Wildlife rescue, rehabilitation, and acquisition

## 6.1 Primary acquisition: Wildlife Rescue Program — APPROVED

The core rescue loop is:

**Rescue opportunity → Mission briefing → Expedition → Locate wildlife → Rescue → Safe transport → Rehabilitation / assessment → Suitable habitat or release decision.**

A rescued animal should not automatically become a habitat-ready exhibit.

## 6.2 Expedition maps

- Expeditions take place in separate mission maps / instances from the player's main sanctuary.
- The initial development target is one reusable Borneo-inspired expedition map with varied mission objectives and search locations.
- Do not create a separate map for every animal at the start.
- Sanctuary remains the home and management center.

Mission activities may include searching, interpreting clues, reaching an animal, assessing the situation, carrying out a safe rescue, and returning the animal.

## 6.3 Rehabilitation

The Rehabilitation Center supports:
- Initial assessment.
- Quarantine when needed.
- Veterinary check and treatment.
- Recovery and monitoring.
- Behavioral assessment.
- Readiness decision for a suitable habitat or a release/transfer program.

Some animals may be eligible for release back into an appropriate natural environment rather than remaining permanently in the sanctuary. This is a meaningful conservation outcome and a recommended future system; exact rules and implementation are **OPEN**.

## 6.4 Transfers and partnerships — APPROVED

The player may receive wildlife through conservation transfers and institutional partnerships in addition to direct rescue. These opportunities should require suitable capacity, facilities, habitat, and conservation reputation. This is not equivalent to buying an animal from a regular shop.

---

# 7. Animals, habitats, and welfare

Each species should have data describing relevant needs. The first version can use a manageable, simplified model, but it must avoid treating all animals as interchangeable.

Potential needs include:
- Habitat / biome compatibility.
- Space and capacity.
- Vegetation and environmental features.
- Food and water.
- Shelter / resting areas.
- Enrichment.
- Health and treatment.
- Social or group requirements.
- Safe separation from visitors and hazards.

Animals should show recognizable species-specific behavior. Examples:
- Orangutans climb, move between trees/structures, rest, feed, and use appropriate enrichment.
- Bekantan spend time in riverine environments and exhibit group-oriented behaviors appropriate to the species.

Do not falsely assign species behaviors to one another. Exact animation sets, social simulation, reproduction, and life-cycle systems are **OPEN** and should be scoped carefully.

---

# 8. Visitors and nature-based recreation

Visitor content supports education, atmosphere, and the sanctuary economy. It must not turn the game into a generic theme park or compromise animal welfare.

Potential visitor facilities:
- Entrance / ticketing.
- Visitor and information center.
- Education center and interpretation boards.
- Viewing decks and observation towers.
- Canopy walkway.
- Riverside boardwalk.
- Wildlife photography hide.
- Rest areas and visitor amenities.
- River canoe or similar nature-based activity as a later feature.
- Gift shop / basic visitor services.

Visitor paths must remain separate from protected animal areas where required. Visitor satisfaction and income should not reward overcrowding or disturbing animals.

---

# 9. UI and navigation

## 9.1 Main menu — DIRECTOR GUIDANCE
- Play / Continue.
- Settings.
- Credits.
- Introductory context for new players.

## 9.2 On-screen HUD — DIRECTOR GUIDANCE
Keep the HUD readable and responsive to screen size. Candidate persistent information:
- Coins.
- Research Points.
- Sanctuary Level / XP.
- Conservation Reputation.
- Active mission / important task.
- Important animal or facility alerts.
- Contextual interaction prompts.

## 9.3 Main menus — DIRECTOR GUIDANCE
- **Build:** terrain, vegetation, natural structures, water, shelters, enrichment, fences, paths, facilities.
- **Animals:** species roster, profiles, health, habitat, needs, treatment, rescue/transfer history.
- **Missions:** rescue opportunities, briefing, prerequisites, expedition access, results.
- **Map:** sanctuary overview and separate expedition map.
- **Management:** animals, habitats, supplies, facilities, staff, visitors, finances.
- **Research:** species knowledge, care methods, equipment, facilities, biome unlocks.
- **Shop:** construction objects, facilities, tools, supplies, decorations. Not a normal animal shop.

UI wording, iconography, exact layout, and responsive breakpoints require UX prototyping.

---

# 10. Economy and progression

Keep the roles of the following progression systems distinct.

| System | Intended purpose |
|---|---|
| Coins | Construction, facilities, services, supplies, repairs, and other operational purchases |
| Research Points | Unlock knowledge, equipment, care methods, species information, and advanced content |
| Sanctuary XP / Level | Represents overall development and gates selected progression milestones |
| Conservation Reputation | Represents trust and performance; unlocks transfers, partnerships, and special opportunities |

Possible earning sources include visitor services, completed objectives, conservation work, research, and progression rewards. Avoid balancing the game around a single repetitive grind.

### Biome unlocks
Unlocking a biome provides the player with access to the related biome content, objects, environmental rules, and potentially relevant wildlife opportunities. The player then chooses where to build it within valid available land and designs the space themselves. The game must not automatically impose a fixed layout.

Exact prices, XP curves, progression pacing, and unlock prerequisites are **OPEN**.

---

# 11. End-to-end player journey

1. **Open Game / Main Menu:** new player selects Play; returning player continues.
2. **Arrival:** player appears in their own sanctuary.
3. **Tutorial:** learn movement, map, basic UI, and sanctuary goals in the world.
4. **First Build:** prepare a basic, suitable habitat and learn the builder.
5. **First Rescue Opportunity:** receive a mission briefing.
6. **Expedition:** enter a separate Borneo-inspired mission map, search, and rescue.
7. **Return and Rehabilitation:** bring the animal to the rehabilitation center for assessment and care.
8. **Habitat Readiness:** make sure a suitable habitat exists; satisfy essential requirements.
9. **Animal Care:** monitor needs, health, environment, and welfare.
10. **Sanctuary Operation:** develop visitor education and services without compromising protected areas.
11. **Research and Progression:** earn resources, unlock equipment and construction content.
12. **Expansion:** unlock additional biome content and choose where to build it.
13. **Advanced Conservation:** undertake more complex rescues, transfers, partnerships, and habitat projects.
14. **Long-term Play:** improve animal welfare, redesign the sanctuary, complete conservation goals, and expand available content.

The game should not have a forced final ending. Long-term play is a continuing cycle:

**Explore → Rescue → Rehabilitate → Build → Care → Manage → Research → Expand.**

Players can choose which activity to prioritize in a given session.

---

# 12. Initial playable scope versus long-term vision

## 12.1 Initial playable scope — RECOMMENDED

Prove a small, complete gameplay loop before building the entire vision.

| System | Initial target |
|---|---|
| Sanctuary | One main sanctuary with one focused starting area |
| Environment | Borneo-inspired lowland tropical rainforest and freshwater riverine setting |
| Builder | Limited terrain shaping and a small modular object set |
| Validation | Green / yellow / red placement feedback for a small set of rules |
| Camera | Third-person Exploration and free-camera Build Mode |
| Build camera | Overview, Design, and Precision views (can be introduced incrementally) |
| Wildlife | One fully working species first; second species only when scope permits |
| Rescue | One reusable expedition map and a small set of mission variations |
| Rehabilitation | Basic assessment, quarantine/treatment state, and habitat readiness |
| Care | Core needs such as food, health, habitat quality, and enrichment |
| Economy | Basic Coins and a simple research/progression loop |
| Visitor | Basic entrance, paths, information, and a viewing location |
| Saving | Persist player-owned construction and essential progression/animal data |

**Do not attempt all biomes, dozens of species, advanced staff simulation, complex ecosystems, or a full economy before the core loop works.**

## 12.2 Long-term additions
- More species and species-specific behavior.
- More biome families.
- Expanded rescue regions and mission variation.
- Conservation transfers and institutional partnerships.
- Release programs where appropriate.
- Deeper research and veterinary systems.
- More visitor facilities and nature-based activities.
- Advanced management and staff systems.
- More powerful builder tools and blueprint sharing, subject to technical validation.

---

# 13. Visual direction and technical guardrails

## 13.1 Art direction — APPROVED FOR PROTOTYPE 0.1

**Stylized Natural Realism:** credible natural forms with a Roblox-friendly level of detail.

Avoid:
- Toy-like low-poly cubes as the dominant look.
- Chibi/cartoon wildlife proportions.
- Extreme photorealism that is expensive or visually inconsistent.
- Neon green, excessive bloom, heavy fog, or overprocessed lighting.
- Repetitive identical trees and unnatural forest repetition.
- Unrelated asset styles mixed together.

The environment should feel natural, layered, and readable. Use vegetation variety, understory, canopy layering, believable riverbanks, and clear visitor routes as the environment matures.

## 13.2 Technical guardrails
- Build for Roblox performance, including mobile.
- Use efficient meshes, materials, collisions, and streaming/area considerations where appropriate.
- Test placement, pathfinding, camera movement, and interaction on target devices.
- Persist player construction reliably; do not assume a live session is sufficient.
- Validate build and habitat rules on the server where necessary; do not rely only on client-side visual indicators for authoritative state.
- Do not introduce a tooling pipeline (including Rojo synchronization) without a scoped test and explicit validation.
- Use Blender for asset creation experiments where helpful; preserve source files and document repeatability, asset licensing, geometry, material count, collision, file size, and in-Studio result.

---

# 14. Current prototype context (10 December 2026)

- Project repository: `nizzarss/wildlife-rescue-park`.
- Prototype Build 0.1 is in progress.
- Initial area is Borneo-inspired lowland rainforest plus freshwater riverine setting.
- Checkpoint 1 was accepted for **spatial layout only**, not final visual quality.
- Checkpoint 2 (one Blender tropical-tree asset test) was authorized.
- The first asset test should validate scale, near/far silhouette, materials, collision, polygon/triangle count, export, file size, and in-Studio performance.
- Do not produce many tree variants before the first tree pipeline test passes.
- Rojo 7.7.0 is installed in Studio but remains disconnected; do not sync or activate blindly.
- Checkpoint 3 / broad environment refinement is not yet authorized by the recorded project status.
- Current prototype limitations noted in the Checkpoint 1 report: placeholder trees look repetitive/lollipop-like, canopy is not yet dense, understory is missing, riverbanks are too uniform, path contrast needs work, and lighting/performance tuning remains.
- Five navigation routes were tested and passed, but some routes reportedly required small jumps; verify whether visitor routes should be traversable without jumping.
- FPS, MicroProfiler, and Android device performance were not yet measured in the recorded Checkpoint 1 status.
- The next development focus is the authorized single-tree asset experiment and its evidence/review, not full implementation of every system in this Bible.

This section is a snapshot, not a permanent state. Update it when new verified checkpoint evidence is accepted.

---

# 15. Open questions — do not invent answers

These topics are not locked by this Product Bible:
- Exact sanctuary dimensions, property expansion model, and final build limits.
- Which terrain features are fixed world anchors and which are sculptable.
- Whether the overall experience is public shared multiplayer, private servers, or supports both.
- Exact save architecture and data budgets.
- Detailed object catalog, prices, grid rules, placement tolerances, and editor controls.
- Per-species welfare metrics and biological thresholds.
- Exact animal roster and first-release species count.
- Expedition mission generation and difficulty system.
- Whether and how release-to-wild gameplay is implemented.
- Staff hiring and simulation depth.
- Visitor crowd simulation and economy balance.
- Exact biome unlock order and progression curves.
- Final UI layouts and input bindings for PC/mobile/controller.

When working on an open question, present options with trade-offs and recommend one. Do not silently turn an open question into an approved decision.

---

# 16. Rules for Claude and development agents

Before any implementation:
1. Read this Product Bible.
2. Identify the exact approved decision(s) and scope relevant to the task.
3. State what will change and what will not change.
4. Separate assumptions from verified facts.
5. Avoid expanding scope without authorization.
6. Preserve source files and provide reproducible steps.
7. Test in Roblox Studio and report limitations honestly.
8. Provide evidence (screenshots, measurements, commit SHA, changed files, and test results as applicable).
9. Stop at the assigned checkpoint and wait for Product Director review when a checkpoint is specified.
10. Do not rewrite this Product Bible or change approved decisions as a side effect of an implementation task.

### Required agent report format
- **Task / checkpoint**
- **Decision IDs and scope followed**
- **Changes made**
- **Files and commit SHA**
- **Tests performed**
- **Evidence**
- **Known gaps / risks**
- **Next proposed step**
- **Any conflict with this Product Bible**

---

# 17. Decision history

| Date | ID | Decision / update | Status |
|---|---|---|---|
| 10 Dec 2026 | PD-001 | One sanctuary with multiple biome zones unlocked progressively | APPROVED |
| 10 Dec 2026 | PD-002 | Wildlife rescue primary; conservation transfers and partnerships supplementary | APPROVED |
| 10 Dec 2026 | PD-003 | Limited free terrain shaping + modular objects | APPROVED |
| 10 Dec 2026 | PD-004 | Balanced management, creativity/building, and exploration | APPROVED |
| 10 Dec 2026 | PD-005 | Player determines sanctuary layout within valid buildable land | APPROVED |
| 10 Dec 2026 | PD-006 | Green / yellow / red compatibility and placement validation | APPROVED |
| 10 Dec 2026 | PD-007 | Third-person Exploration Mode + free-camera Build Mode | APPROVED |
| 10 Dec 2026 | PD-008 | Build camera views: Overview, Design, Precision | APPROVED |
| 10 Dec 2026 | PD-009 | Product Bible is the continuously maintained canonical source of truth; every approved PO instruction affecting the game must be documented, versioned, and traced | APPROVED |

---

# 18. Product coverage register and future specification map

This register defines the full areas that the Product Bible must eventually cover. `DEFINED` means the current document contains a usable direction; it does not mean the system is implemented. `PARTIAL` means the vision is known but detailed requirements remain. `OPEN` means no approved detailed design exists yet. Update these statuses as specifications mature.

| Area | Coverage status | What the Product Bible must eventually specify |
|---|---|---|
| Product vision, genre, pillars | DEFINED | Player promise, audience, differentiators, non-goals, success criteria |
| Roles and governance | DEFINED | PO/Director/Claude/agent authority, approval gates, reporting, change control |
| First-time user experience | PARTIAL | Onboarding, tutorial, first-session goals, accessibility, retention of tutorial state |
| Main menu and HUD | PARTIAL | Screen hierarchy, states, responsive layouts, navigation, notifications, settings |
| Sanctuary world/map | PARTIAL | Plot dimensions, terrain layers, fixed anchors, buildable regions, travel distances, expansion boundaries |
| Player layout freedom | DEFINED / PARTIAL | Placement freedom, land rules, grid/free placement, zoning, snapping, undo, blueprint behavior |
| Biome system | PARTIAL | Biome definitions, environmental parameters, unlock conditions, compatibility matrix, transitions |
| Habitat Builder | PARTIAL | Tool behavior, object catalog, selection, manipulation, placement preview, terrain tools, validation |
| Compatibility validator | PARTIAL | Rule severity, green/yellow/red logic, exact messages, data-driven rules, server authority |
| Animal roster and biology | PARTIAL | Species profiles, needs, behavior, social rules, welfare thresholds, habitat requirements, sourcing |
| Animal AI and animation | OPEN | State machines, navigation, interactions, species-specific animations, performance budgets |
| Rescue and expeditions | PARTIAL | Mission lifecycle, map structure, discovery, rescue interactions, difficulty, outcomes, replayability |
| Rehabilitation and veterinary | PARTIAL | Assessment, quarantine, treatment, recovery, readiness, release/transfer decisions |
| Animal care and welfare | PARTIAL | Needs, schedules, feeding, cleaning, enrichment, alerts, consequences, player actions |
| Visitor and education | PARTIAL | Visitor behavior, routes, observation safety, satisfaction, education, services, crowd limits |
| Management and facilities | PARTIAL | Facility functions, maintenance, storage, staff, capacity, operating costs |
| Research and progression | PARTIAL | Research trees, XP/level gates, reputation, unlocks, pacing, balancing |
| Economy and shop | PARTIAL | Sources/sinks, prices, upkeep, inventory, anti-grind, fairness, purchase feedback |
| Multiplayer and permissions | OPEN | Shared/private sanctuary model, plot ownership, permissions, collaboration, grief prevention |
| Saving and persistence | OPEN | Player data schema, autosave, failure recovery, version migration, data budgets |
| Camera and controls | DEFINED / PARTIAL | Mode transitions, PC/mobile/controller mappings, camera collision, input conflicts, accessibility |
| Art direction and environment | DEFINED / PARTIAL | Style guide, scale, palettes, lighting, vegetation rules, readability, reference library |
| 3D asset pipeline | PARTIAL | Source formats, export conventions, licenses, naming, LOD, collision, budgets, validation |
| Audio and feedback | OPEN | UI, environmental ambience, animal sounds, accessibility controls, mix priorities |
| Monetization and rewards | OPEN | Ethical monetization boundaries, optional purchases, fairness, no pay-to-win welfare shortcuts |
| Safety, moderation, community | OPEN | Chat/social risks, reporting, player content safety, moderation responsibilities |
| Analytics and telemetry | OPEN | Privacy-aware events, funnel metrics, performance metrics, retention and balancing indicators |
| QA and acceptance | PARTIAL | Test matrix, regression, device coverage, performance budgets, release gates, bug severity |
| Live operations and updates | OPEN | Event cadence, new content process, seasonal updates, compatibility and rollback |
| Localization | OPEN | Supported languages, terminology glossary, translation workflow, UI text constraints |
| Roadmap and release planning | DEFINED / PARTIAL | Phase sequence and gates are defined in Section 19; detailed estimates, capacity, and release dates remain open |

### 18.1 System-spec template

For every major system added or substantially revised, use this structure where applicable:

1. **System ID and title**
2. **Status:** APPROVED / DIRECTOR GUIDANCE / PROPOSED / OPEN / IN DEVELOPMENT / IMPLEMENTED / VERIFIED / DEPRECATED
3. **Purpose and player value**
4. **Design principles and non-goals**
5. **Player flow and state transitions**
6. **Functional requirements** (stable IDs such as `WRP-BLD-001`)
7. **UI and controls**
8. **Rules, validation, and edge cases**
9. **Data and persistence**
10. **Dependencies and integration points**
11. **Performance, security, and exploit considerations**
12. **Accessibility and device behavior**
13. **Acceptance criteria / test cases**
14. **Implementation status and evidence**
15. **Open questions, risks, and change history**

### 18.2 Requirement traceability

As detailed specifications are added, assign stable requirement IDs by system, for example:
- `WRP-UX-###` — UI and user experience.
- `WRP-MAP-###` — world and map.
- `WRP-BLD-###` — builder and placement.
- `WRP-ECO-###` — biome and ecology.
- `WRP-ANI-###` — animals and welfare.
- `WRP-RSC-###` — rescue and expedition.
- `WRP-CAM-###` — camera and controls.
- `WRP-ECN-###` — economy and progression.
- `WRP-DAT-###` — saving and data.
- `WRP-TEC-###` — technical architecture and performance.
- `WRP-QA-###` — QA and acceptance criteria.

Each requirement should have a status and, when practical, a link to its implementation PR, test evidence, or known issue. Do not reuse an ID for a different requirement.

### 18.3 Versioning policy

- **Major version (2.0, 3.0):** a major restructuring or a substantial change to product foundations that remains explicitly authorized by the PO. Do not use a major version merely because the file is long.
- **Minor version (1.1, 1.2):** new approved systems, meaningful new requirements, or substantive clarifications that expand the specification without overturning its foundations.
- **Patch version (1.1.1):** typo fixes, link corrections, formatting, or editorial changes that do not alter meaning.
- Every published revision must include a date and a concise revision history entry.
- Keep prior releases in Git history. Do not replace historical versions in a way that destroys traceability.

### 18.4 Revision history

| Version | Date | Summary | Source / authority |
|---|---|---|---|
| 1.0 | 10 Dec 2026 | Initial product foundation covering vision, approved core decisions, sanctuary, builder, rescue, welfare, camera, UI, progression, prototype context, and agent rules | PO selections and Product Director's consolidated specification |
| 1.1 | 10 Dec 2026 | Added mandatory living-document governance, canonical-source rules, update workflow, detail/evidence standards, full-system coverage register, requirement traceability, and versioning policy | Explicit PO instruction to continuously update and comprehensively maintain this document |
| 1.2 | 12 Dec 2026 | Added the phase-based development workflow from product governance and discovery through pre-production, Prototype Build 0.1, vertical slices, alpha, beta, launch, and live operations; defined gates, deliverables, readiness/completion rules, and immediate next steps | PO request for a complete game development workflow; Product Director sequencing recommendation |

---

# 19. End-to-end development workflow and production stages

**Purpose:** Define the recommended sequence for building Wildlife Rescue Park from its current prototype through a stable launch and ongoing content operation. This is the canonical production workflow. It does not claim that future phases are already funded, staffed, implemented, or scheduled.

## 19.1 How to read and apply the roadmap

- The phase sequence expresses dependencies and recommended order, not fixed calendar dates.
- A phase is not complete because code exists or an agent reports that work is finished. It is complete only when its deliverables, tests, evidence, and acceptance gate have been reviewed.
- Work may overlap only when dependencies are understood and the Product Director explicitly scopes the parallel work.
- Each phase should be split into small tasks and reviewable checkpoints. Avoid large, vague assignments such as “build the whole game.”
- Use one representative feature to validate a system before mass-producing content.
- The Product Bible records product intent and acceptance conditions. Technical design documents may hold implementation detail, but must link back to this Bible and must not contradict it.
- Scope should be reduced before quality gates are skipped. A smaller proven feature is preferable to a large unverified feature.

### Phase completion states

| State | Meaning |
|---|---|
| NOT STARTED | No authorized implementation work has begun. |
| READY | Scope, dependencies, acceptance criteria, and resources are sufficiently clear. |
| IN PROGRESS | Authorized work is underway. |
| BLOCKED | A dependency, decision, technical issue, or access requirement prevents progress. |
| READY FOR REVIEW | Agent submitted evidence and claims the acceptance criteria are met. |
| ACCEPTED | Product Director reviewed the evidence and accepted the defined scope. |
| REJECTED / REWORK | Evidence reveals a material gap; corrections are required. |
| DEFERRED | Deliberately moved to a later phase without pretending it is complete. |

Only use ACCEPTED after review. An implementation may be technically merged and still not be accepted as a product feature.

## 19.2 Roadmap overview

| Phase | Name | Main result | Gate |
|---|---|---|---|
| 0 | Product governance and scope control | One controlled vision, requirements, decisions, and change history | Scope and authority are clear |
| 1 | Product discovery and game design | Playable loop, system designs, UX flows, initial content scope | PO/Director accepts the design baseline |
| 2 | Technical pre-production | Proven development pipeline, architecture decisions, data and performance strategy | Critical technical risks have tested answers |
| 3 | Prototype Build 0.1 — environment and asset proof | A representative sanctuary environment and one validated tree asset pipeline | Environment/asset evidence accepted |
| 4 | Core interaction and camera foundation | Reliable avatar exploration and free-camera building foundation | Player can navigate and switch modes reliably |
| 5 | Habitat Builder vertical slice | Player can author, validate, save, and revisit a small habitat layout | One complete build workflow passes tests |
| 6 | Wildlife vertical slice | One species behaves and responds to habitat and welfare needs | One complete animal-care loop is convincing and stable |
| 7 | Rescue and rehabilitation vertical slice | Expedition leads to rescue, rehabilitation, and habitat/release decision | One complete conservation loop works |
| 8 | Sanctuary management and progression MVP | Resources, research, levels, reputation, and core management connect | The core game loop has understandable progression |
| 9 | Visitor, education, and recreation MVP | Visitors use safe routes and meaningful nature/education facilities | Visitor layer works without harming animal welfare |
| 10 | Content production and expansion | More species, biome content, objects, and mission variations | New content passes reusable content standards |
| 11 | Alpha integration and quality hardening | Integrated game with persistence, security, performance, and regression coverage | Alpha acceptance checklist passes |
| 12 | Beta, release preparation, and launch | Accessible, understandable, stable release candidate and launch package | Release go/no-go approved |
| 13 | Live operations and ongoing development | Safe updates, monitoring, fixes, events, and new content | Each release passes its own change and QA gates |

## 19.3 Phase 0 — Product governance and scope control

**Purpose:** Prevent vision drift, duplicated work, and unreviewed implementation.

### Activities
1. Maintain this Product Bible and its decision history.
2. Keep approved decisions, Director guidance, proposals, and open questions visibly separate.
3. Assign requirement IDs to meaningful requirements.
4. Create a task brief before agent implementation.
5. Define the current milestone and explicitly list what is outside scope.
6. Review risks, dependencies, and available development capacity.
7. Maintain a single current status for each checkpoint and system.

### Required outputs
- Current Product Bible.
- Decision log and requirement traceability.
- Milestone/task brief.
- Open-question and risk register.
- Current project status with links to evidence and PRs.

### Acceptance gate
No implementation task begins without a known scope, owner/agent, relevant requirements, expected output, and review method. High-impact or irreversible actions remain subject to PO approval.

**Lifecycle:** Continuous throughout the project.

## 19.4 Phase 1 — Product discovery and game design

**Purpose:** Turn the approved vision into testable player experiences before implementing a large amount of content.

### Activities
1. Define target audience, play session expectations, and the first-session experience.
2. Map the main player journey: arrive, learn, build, rescue, rehabilitate, care, manage, research, and expand.
3. Create flow diagrams for the main menus, HUD, sanctuary navigation, Build Mode, animal profile, mission briefing, expedition, and rehabilitation.
4. Write functional specifications for the core systems.
5. Define a minimum playable release (MPR) — the smallest integrated version that proves the game is fun and understandable.
6. Maintain a prioritization list: must-have, should-have, later, and explicitly out of scope.
7. Review the design for conservation consistency, accessibility, and mobile usability.

### Required outputs
- Player journey and gameplay loop.
- UX/UI flow and low-fidelity wireframes.
- Initial system specifications.
- MPR scope and non-goals.
- Acceptance criteria for the next prototype.

### Acceptance gate
The team can explain what the player does in the first session, what the central repeatable loop is, what makes this game distinct, and which features are deliberately deferred.

**Important:** Concept art and generated map illustrations are references, not final production specifications or fixed layouts.

## 19.5 Phase 2 — Technical pre-production and pipeline proof

**Purpose:** Discover high-risk technical constraints early, before mass asset creation or complex systems depend on untested assumptions.

### Activities
1. Confirm the Roblox Studio project structure, version-control workflow, naming conventions, and backup/recovery process.
2. Document how source code and Studio-authored content are synchronized. Keep Rojo disconnected until a scoped test proves the intended workflow and the Director authorizes adoption.
3. Validate one Blender-to-Roblox asset export path and preserve editable source assets.
4. Establish asset budgets and measurement practices: geometry, triangles, materials, textures, collisions, file sizes, and in-game performance.
5. Make a technical design proposal for player data, saved sanctuary layouts, and recovery from interrupted saves.
6. Identify multiplayer ownership and permissions requirements before designing shared-world data or collaboration features. The final multiplayer model remains open until a PO decision is recorded.
7. Establish a test place and repeatable Studio test procedure.
8. Identify PC and mobile performance targets and define how they will be measured; do not invent target numbers without profiling evidence.

### Required outputs
- Technical architecture note.
- Repository and project workflow instructions.
- Tested asset import/export sample.
- Asset budget and measurement template.
- Save/persistence proposal and risk assessment.
- PC/mobile test plan.
- Toolchain decision log.

### Acceptance gate
The team can reliably create, version, import, test, and recover a small representative asset/project change. High-risk unknowns are either proven with evidence or explicitly accepted as risks.

## 19.6 Phase 3 — Prototype Build 0.1: environment and asset proof

**Purpose:** Validate the visual foundation, spatial layout, and first repeatable natural-asset pipeline. This is the phase currently underway in the recorded project status.

### Scope
- One Borneo-inspired lowland tropical rainforest and freshwater riverine environment.
- Basic sanctuary blockout and circulation.
- Representative visitor routes and key natural landmarks.
- Protected habitat areas conceptually separated from visitor circulation.
- One tropical tree asset test created through the proposed Blender pipeline.
- No mass production of trees, animals, buildings, or biome variants yet.

### Checkpoints
**Checkpoint 0 — Preflight**
- Confirm Studio project and branch.
- Confirm required tools and access.
- Record baseline project state and risks.
- No broad asset creation.

**Checkpoint 1 — Spatial blockout**
- Validate the scale and broad relationships of forest, river, paths, bridge/boardwalk, dock, spawn, observation area, and protected areas.
- Test character traversal and basic pathfinding.
- Provide Studio screenshots and a concise build report.

**Checkpoint 2 — One Blender tree asset**
- Create one representative tropical tree, not a collection.
- Preserve the Blender source file and any procedural script.
- Export and import to Studio.
- Measure scale, near/far silhouette, materials, triangle/polygon count, collision, file size, and observed performance.
- Test visual consistency against the Stylized Natural Realism direction.
- Record any pipeline limitations.

**Checkpoint 3 — Environment refinement**
- Authorized only after Checkpoint 2 evidence is reviewed and accepted.
- Improve vegetation layering, canopy, understory, riverbank variation, path readability, lighting, and performance.
- Do not expand into unrelated systems.

### Required outputs
- Screenshots from actual Roblox Studio.
- Build report with measurements and known limitations.
- Source asset and exported test asset.
- Reproducible creation/import instructions.
- Commit SHA and changed-file list.

### Acceptance gate
Checkpoint acceptance is scoped. For example, accepting spatial layout does not mean visual quality, performance, or the entire environment is accepted.

### Recorded status as of 12 December 2026
- Checkpoint 1 was accepted for **spatial layout only**, not final visual quality.
- Checkpoint 2 (one Blender tropical-tree test) was authorized; completion and acceptance must be confirmed from submitted evidence.
- Checkpoint 3 has not been authorized in the recorded status.
- Rojo 7.7.0 is installed in Studio but remains disconnected; do not sync/activate blindly.
- FPS, MicroProfiler, and Android performance have not yet been recorded as validated.
- Known environment gaps include repetitive placeholder trees, incomplete canopy, missing understory, uniform riverbanks, path-contrast work, and unmeasured performance/lighting.

This status must be updated only when fresh evidence is reviewed.

## 19.7 Phase 4 — Core interaction and camera foundation

**Purpose:** Make it comfortable to inhabit the sanctuary before adding complex building and animal systems.

### Activities
1. Implement reliable avatar movement and third-person Exploration Mode.
2. Implement the free camera for Build Mode independently of the avatar.
3. Preserve avatar location and restore it on exit from Build Mode.
4. Implement camera pan, zoom, rotate/orbit, and collision/obstruction handling.
5. Provide Overview, Design, and Precision views.
6. Provide context-aware interaction prompts for facilities and objects.
7. Prototype the PC input scheme and mobile touch controls.
8. Test transitions, input conflicts, and camera readability.

### Required outputs
- Playable camera/movement prototype.
- Controls specification for PC and mobile.
- Test evidence covering camera transitions and common edge cases.

### Acceptance gate
A player can explore naturally, enter Build Mode, inspect the land from useful angles, exit Build Mode, and resume from the preserved avatar position without losing control or becoming stuck. Mobile usability must be demonstrated, not assumed.

## 19.8 Phase 5 — Habitat Builder vertical slice

**Purpose:** Prove the central creative promise: players can design their own habitat rather than being forced into a fixed layout.

### Minimum vertical-slice scope
- A buildable plot with clear boundaries.
- A small terrain-shaping toolkit with safe limits.
- A representative set of terrain, vegetation, rocks, water/landscape, shelter, enrichment, boundary, and path objects.
- Placement preview with green/yellow/red status.
- Select, move, rotate, remove, and supported elevation adjustment.
- Collision and boundary checks.
- Habitat zone and player-authored layout support.
- Save and reload the test layout.
- Clear error messages and guidance.

### Validation rules
- Hard failures block invalid placement.
- Non-critical quality issues warn but can remain editable.
- Essential animal welfare requirements are checked before assigning an animal, not merely when placing decorative objects.
- Validation must be consistent and resistant to client-side manipulation.

### Required outputs
- Builder interaction specification.
- Object catalog sample and metadata format.
- Placement-validation rule set.
- Saved-layout prototype.
- PC/mobile test evidence.
- Performance profile for a representative built area.

### Acceptance gate
A player can independently create a small habitat from an initially unarranged plot, revise the design, understand validation feedback, save it, leave, and return without the layout being corrupted. A second player/test account or fresh session should verify persistence if the chosen architecture supports it.

## 19.9 Phase 6 — Wildlife vertical slice

**Purpose:** Prove that animals feel like living wildlife with species-specific needs, rather than static decorations.

### Activities
1. Select one representative first species for implementation based on product value, asset feasibility, and behavior complexity. The initial candidate list includes Bornean orangutan and bekantan, but the first implementation choice must be recorded rather than assumed.
2. Create an animal data profile: habitat needs, food, shelter, enrichment, space, and welfare conditions.
3. Implement a small, readable behavior set: idle, move, rest, eat, explore, and species-specific signature behavior as appropriate.
4. Implement basic navigation and obstacle handling.
5. Implement health and welfare states with understandable indicators.
6. Connect the animal to Habitat Builder compatibility checks.
7. Create an animal profile and contextual care interactions.
8. Test overcrowding, missing needs, inaccessible areas, and recovery after environment changes.

### Required outputs
- One functional species model and animations.
- Species profile and needs data.
- Behavior/AI state specification.
- Welfare feedback UI.
- Habitat compatibility tests.
- Performance and navigation evidence.

### Acceptance gate
One animal can inhabit a valid habitat, show recognizable behavior, respond to its environment and needs, navigate reliably, and present clear welfare feedback. The system must support future species through data-driven extension rather than a one-off hard-coded implementation.

## 19.10 Phase 7 — Rescue and rehabilitation vertical slice

**Purpose:** Connect exploration to meaningful conservation outcomes.

### Activities
1. Create a mission briefing and rescue opportunity flow.
2. Build one reusable expedition map based on the initial Borneo context.
3. Implement one complete rescue mission type first.
4. Add search/discovery clues and a clear mission objective.
5. Implement safe rescue interaction and transport/return flow.
6. Bring the animal into a rehabilitation assessment state.
7. Implement the initial assessment, quarantine/treatment where required, recovery progress, and readiness.
8. Check whether the sanctuary has capacity and a suitable habitat before placement.
9. Record a rescue history and outcome.
10. Keep release-to-wild or transfer outcomes as separate designs to be specified before implementation.

### Required outputs
- Mission flow and mission-state model.
- Expedition blockout.
- Rescue interaction prototype.
- Rehabilitation UI and state model.
- End-to-end rescue test report.

### Acceptance gate
A player can receive a mission, travel to the expedition map, complete a rescue, return to the sanctuary, rehabilitate the animal, and reach a valid next outcome without bypassing welfare or capacity rules.

## 19.11 Phase 8 — Sanctuary management and progression MVP

**Purpose:** Make the sanctuary a coherent management game rather than a sequence of disconnected features.

### Activities
1. Define the basic operational resources and their sources/sinks.
2. Implement Coins for construction and operational purchases.
3. Implement an initial Research Points loop for knowledge and content unlocking.
4. Implement Sanctuary XP/Level for broad development milestones.
5. Implement Conservation Reputation for transfer and partnership opportunities.
6. Create essential management panels for animals, habitats, supplies, and facilities.
7. Add a small set of goals, tasks, and progression rewards.
8. Ensure rewards do not encourage overcrowding, neglect, or harmful shortcuts.
9. Verify persistence, exploit resistance, and balance assumptions.

### Required outputs
- Economy and progression specification.
- Basic management UI.
- Resource event and transaction log.
- Initial progression and unlock table.
- Playtest feedback and balance notes.

### Acceptance gate
A new player can understand how to earn and spend the core resources, why progression is happening, and what useful next goal to pursue. No currency should have an unclear or duplicate purpose.

## 19.12 Phase 9 — Visitor, education, and recreation MVP

**Purpose:** Add a meaningful public-facing sanctuary layer without undermining animal welfare.

### Activities
1. Implement basic visitor arrival and safe navigation.
2. Add one information/education point and one observation location.
3. Add basic visitor satisfaction or feedback if it supports clear player decisions.
4. Implement limited service revenue only where it supports the intended economy.
5. Ensure visitor paths cannot cross restricted habitat boundaries.
6. Measure performance under a representative visitor load.
7. Keep nature-based attractions (boardwalks, observation platforms, canopy walkways) aligned with conservation identity.

### Required outputs
- Visitor flow and route rules.
- Basic education/observation facilities.
- Safety validation.
- Visitor feedback and economy test.
- Performance evidence.

### Acceptance gate
Visitors create useful activity and visual life, routes remain safe, and the player does not gain an incentive to compromise animal welfare.

## 19.13 Phase 10 — Content production and expansion

**Purpose:** Expand breadth only after the core systems can support it.

### Activities
1. Define reusable biome content packages: terrain, vegetation, environmental rules, objects, wildlife compatibility, audio, and lighting.
2. Define reusable species packages: model, rig, animation, behavior, needs, habitat rules, sound, UI profile, and tests.
3. Create additional rescue mission variations using validated mission systems.
4. Add transfers and partnerships when reputation and capacity systems are stable.
5. Add additional biome zones progressively. Unlocking a zone grants content access; the player still designs its layout.
6. Build content validation checklists and asset budgets.
7. Avoid scaling asset quantity faster than the team's ability to test and optimize it.

### Required outputs
- Biome specification and content pack.
- Species specification and content pack.
- Mission variations.
- Updated compatibility matrix.
- Updated budget/performance report.

### Acceptance gate
New content integrates with existing builder, welfare, rescue, UI, and progression systems without bespoke exceptions that create unmaintainable code or break old saves.

## 19.14 Phase 11 — Alpha integration and quality hardening

**Purpose:** Verify that all MVP systems work together as one game.

### Focus areas
- Full first-session onboarding.
- Complete build → rescue → rehabilitation → care → management loop.
- Persistence and recovery after disconnect/rejoin.
- Server authority and exploit resistance.
- Multiplayer and permissions according to the PO-approved model.
- PC and mobile usability.
- Performance profiling, memory, streaming, physics, pathfinding, and UI responsiveness.
- Accessibility and clear feedback.
- Regression testing across old and newly saved sanctuaries.
- Bug triage by severity and player impact.

### Required outputs
- Integrated alpha build.
- Test matrix and regression suite.
- Performance report on supported devices.
- Save migration and recovery tests.
- Known-issues list.
- Alpha acceptance report.

### Acceptance gate
No unresolved critical data-loss, exploit, safety, or progression-blocking defect. Core game loop can be completed repeatedly, and tested device performance is acceptable against targets defined from actual profiling.

## 19.15 Phase 12 — Beta, release preparation, and launch

**Purpose:** Prepare a release that players can understand, access, and trust.

### Activities
1. Conduct structured external playtests with clear feedback questions.
2. Fix high-impact usability and stability issues.
3. Finalize onboarding, help, controls, settings, and accessibility basics.
4. Verify game permissions, moderation, privacy, and platform requirements.
5. Prepare icon, thumbnails, description, screenshots, and update notes.
6. Verify save compatibility and rollback/recovery plan.
7. Confirm monetization boundaries and purchase behavior, if any monetization has been approved.
8. Make a release go/no-go decision based on evidence, not optimism.

### Required outputs
- Beta test summary.
- Release candidate.
- Final QA and platform compliance checklist.
- Store/publication assets.
- Support and rollback plan.
- Release notes.

### Acceptance gate
A first-time player can understand the premise and first goal; core features work; known issues are documented; persistence and performance have been tested; required publication checks pass; release is explicitly authorized.

## 19.16 Phase 13 — Live operations and ongoing development

**Purpose:** Maintain trust and improve the game after launch without destabilizing existing player sanctuaries.

### Activities
1. Monitor crashes, errors, save failures, performance, and player-reported issues.
2. Triage defects before adding large new features.
3. Use small controlled releases and rollback plans.
4. Keep save-data migrations backward-compatible where feasible.
5. Add species, biome content, missions, facilities, and seasonal activities only after their dependencies are ready.
6. Publish clear change notes.
7. Review privacy-aware gameplay metrics and feedback.
8. Update this Product Bible and related system specifications whenever the PO approves a material change.

### Acceptance gate
Every update has a scope, test plan, data compatibility review, release notes, and rollback or mitigation path.

## 19.17 Cross-phase rules

These rules apply to every phase:

### A. Definition of Ready
A task is ready only when it has:
- A clear player-facing purpose.
- Relevant Product Bible decision/requirement IDs.
- Bounded scope and explicit non-goals.
- Known dependencies and risks.
- Acceptance criteria.
- A named owner/agent.
- Required evidence and review checkpoint.

### B. Definition of Done
A task is not done until:
- The implementation matches the approved scope.
- Tests are performed and results are recorded.
- Evidence is attached or linked.
- Known gaps and risks are disclosed.
- Documentation is updated where behavior or requirements changed.
- The relevant reviewer accepts it.

### C. Checkpoint review packet
For implementation checkpoints, require:
1. Branch and commit SHA.
2. Changed-file list.
3. Screenshots or short recordings when visual behavior matters.
4. Test steps and results.
5. Measured numbers when making performance or scale claims.
6. Known issues and deviations.
7. Clear statement of what is complete versus not complete.

### D. Product and technical decision boundaries
- Agents may decide implementation details within a bounded approved task.
- The Product Director may approve routine, reversible decisions within the delegated authority.
- Changes to product pillars, core gameplay loop, player ownership model, monetization direction, major platform/publication decisions, spending, deletion of important data, and other high-impact or irreversible choices require PO approval.
- No agent may silently change approved Product Bible content.
- A tool, code file, PR merge, or screenshot does not by itself prove the feature is accepted.

### E. Evidence and honesty
- Never report untested behavior as working.
- Distinguish Studio test evidence from assumptions or generated concept art.
- Do not claim mobile performance, persistence, multiplayer behavior, or server security is verified without a corresponding test.
- Record the exact test environment and limitations.

## 19.18 Current next-step sequence

Based on the latest recorded project state, the immediate order is:

1. **Finish Checkpoint 2 evidence:** complete the one-tree Blender-to-Studio test and submit source, export, metrics, screenshots, commit SHA, and limitations.
2. **Product Director review:** accept, request corrections, or reject the asset pipeline test based on evidence.
3. **Only after Checkpoint 2 is accepted:** authorize Checkpoint 3 to refine the environment.
4. **In parallel only if explicitly scoped:** detail the next technical pre-production decisions, especially persistence/save architecture and the PC/mobile camera/build input prototype.
5. **After the environment and pipeline are sufficiently proven:** move to the core interaction/camera foundation, then the Habitat Builder vertical slice.
6. Do not jump to multi-species production, many biome packs, or a full economy before the builder and one wildlife loop are proven.

This is a recommended sequence, not a claim that these future tasks have already been authorized or completed. The current approved checkpoint authority remains the controlling instruction.

## 19.19 Workflow change control

If the PO changes a milestone, feature priority, or acceptance condition:
1. Record the instruction and date.
2. Identify impacted phases and dependencies.
3. Update the roadmap and affected system requirements.
4. Explain whether the change adds scope, removes scope, or changes sequence.
5. Increment the Product Bible version.
6. Preserve the previous decision and version history.
7. Notify Claude/agents of the new version and explicitly state which task briefs are superseded.

---

**End of Product Bible v1.2**  
This document remains the canonical living source of truth. All future implementation must follow the approved vision, current phase, authorized checkpoint, and versioned requirements.