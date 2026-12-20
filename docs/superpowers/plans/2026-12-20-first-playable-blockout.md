# First Playable Blockout Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Deliver a cleanly runnable Godot 4 project with a small suburban blockout and a controllable character supporting first- and third-person cameras.

**Architecture:** A main scene owns the environment and district blockout. A reusable player scene owns movement and camera behavior. Input actions are declared in project settings; scripts expose tuning values rather than hard-coding level-specific behavior.

**Tech Stack:** Godot 4.x, GDScript, text-based .tscn scenes, Forward+ renderer.

**Spec:** `docs/superpowers/specs/2026-12-20-everyday-life-simulator-design.md`

## Global Constraints
- Use Godot 4.x syntax and built-in nodes only for this milestone.
- No external asset or runtime dependency.
- Keep the prototype desktop-first and keyboard/mouse playable.
- Use metric scale (1 unit = 1 metre).
- First-person and third-person modes must share one player controller.

## Review Focus
- Diagonal movement must not be faster than straight movement.
- Camera pitch must be clamped and mouse sensitivity must be configurable.
- Camera toggle must not leave both cameras active.
- Player must not fall through the blockout floor.
- Missing optional input events must not prevent the project from loading.

---

### Task 1: Godot project foundation

**Files:**
- Create: `project.godot`
- Create: `README.md`
- Create: `.gitignore`

**Interfaces:**
- Project main scene: `res://scenes/world/main.tscn`
- Renderer: Forward+.

- [ ] Configure project name, viewport, renderer, main scene and input actions.
- [ ] Add ignore rules for Godot cache/import/build output.
- [ ] Document the exact Godot version family and run instructions.
- [ ] Verify project settings and referenced main scene paths.

### Task 2: Reusable player controller

**Files:**
- Create: `scenes/player/player.tscn`
- Create: `scripts/player/player_controller.gd`

**Interfaces:**
- `PlayerController extends CharacterBody3D`
- Input actions: `move_forward`, `move_back`, `move_left`, `move_right`, `jump`, `sprint`, `toggle_camera`, `ui_cancel`.
- Camera mode: `0 = third person`, `1 = first person`.

- [ ] Implement normalized camera-relative movement, acceleration, gravity, jump and sprint.
- [ ] Implement mouse capture/release and clamped camera orbit.
- [ ] Implement camera toggle with one active camera at a time.
- [ ] Add capsule collision and a simple visible placeholder body.
- [ ] Verify script references match scene node names.

### Task 3: District blockout and HUD

**Files:**
- Create: `scenes/world/main.tscn`
- Create: `scripts/ui/debug_hud.gd`
- Create: `scenes/ui/debug_hud.tscn`

**Interfaces:**
- Main scene instantiates `PlayerController`.
- HUD displays camera mode and concise control hints.

- [ ] Build a flat ground, road, sidewalks and simple building masses with primitive meshes.
- [ ] Add lighting, sky/environment and collision geometry.
- [ ] Place player spawn at a safe, walkable position.
- [ ] Add a minimal HUD with camera mode and controls.
- [ ] Verify every external resource path.

### Task 4: Verification and handoff

- [ ] Inspect project files for missing resources, invalid node paths and syntax risks.
- [ ] Run headless editor import/check if Godot is available in the execution environment.
- [ ] If engine execution is unavailable, report that limitation explicitly and provide exact local verification steps.
- [ ] Update README with controls and current prototype limitations.
