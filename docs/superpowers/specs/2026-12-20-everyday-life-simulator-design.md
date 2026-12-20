# Everyday Life Simulator — Design

Date: 2026-12-20
Status: Initial project direction; first vertical slice authorized by the project owner.

## Intent
Build a semi-realistic 3D open-world life simulator about an ordinary person navigating housing, work, money, relationships, urban routines and bureaucracy. Its identity is social satire: dry humour, absurd everyday consequences and occasional fourth-wall breaks. The player should create stories through systems rather than follow a linear story.

## Goals
- Start with one compact, believable North American suburban district; expand by adding modular districts.
- Support first-person and third-person play.
- Build interconnected, persistent systems: clock, needs, money, housing, jobs, shops, NPC schedules, traffic, police and social relationships.
- Make NPCs autonomous agents with schedules, needs and traits, not static quest dispensers.
- Prioritize a stable, playable simulation loop over visual polish.
- Keep systems data-driven, modular and testable.

## Non-goals for the first milestone
- A complete city, complete life simulation, multiplayer, online services or final art.
- Full driving, complex combat, procedural city generation or voice acting.
- Reproducing a real city or identifiable person's likeness.

## First playable milestone
A small third-person/first-person movement prototype in a greyboxed suburban block:
- Godot project opens and runs from a clean checkout.
- WASD movement, mouse look, jump, sprint and camera toggle.
- Basic blockout street, sidewalks and simple building volumes.
- Clear controls and a small debug HUD.
This proves the project structure, scale, camera and movement before expensive content production.

## Approaches considered
1. Godot 4 + GDScript + Blender — selected. Free, lightweight, fast iteration, good 3D workflow and straightforward modular scenes.
2. Unreal Engine — stronger high-end rendering out of the box, but heavier iteration and more overhead for a systems-first solo project.
3. Unity — capable and broad ecosystem, but adds licensing/ecosystem considerations without a decisive benefit for this project's current needs.

## Technical direction
- Engine: Godot 4.x, Forward+ renderer, GDScript, 3D.
- Art: Blender for bespoke models; generated concepts/assets may be used as references, then checked for consistency and licensing.
- World: district scenes loaded as modular areas; shared autoload services for time, economy and save data as those systems are introduced.
- Gameplay: small components with explicit responsibilities; exported tuning values; data resources for jobs, items, NPC profiles and properties.
- Quality: target stable desktop performance first; visual target is detailed stylized realism comparable to mid-budget life/job simulators, not photorealism.

## Core systems roadmap
1. Foundation and player controller.
2. District blockout and navigation scale.
3. Clock, save/load and player needs.
4. Housing, rent, bills and purchases.
5. Job listings, applications, shifts and wages.
6. Shops, inventory, customers and service interactions.
7. NPC routines, traits and social interactions.
8. Traffic, pedestrians, weather and daily population flow.
9. Police, offences, fines and legal consequences.
10. Dating, relationships, cohabitation and breakups.
11. Satirical events, dialogue and fourth-wall moments.
12. Additional districts, optimization, accessibility and polish.

## Design principles
- Systems should interact: missing work affects money; money affects housing; schedules affect relationships; crime affects police attention.
- Humour should emerge from believable systems and timing, not constant random jokes.
- NPCs need memory and agency appropriate to their importance; avoid expensive simulation for distant NPCs.
- Save data must be versioned and resilient to missing or newly added fields.
- Build a thin playable slice before broadening scope; do not create placeholders that masquerade as finished systems.
- No claim of implementation or testing without evidence.
