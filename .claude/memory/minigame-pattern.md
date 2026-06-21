---
name: minigame-pattern
description: Complete blueprint for creating a new WarioWare-style minigame in this project — contract, file list, event types, .yyp registration, child object patterns
metadata:
  type: project
---

## Minigame architecture

Room: `rm_minigame`, 640×360. All minigames run in this single room.  
`MINIGAME_RESOLVE_FRAMES = 300` (5 s @ 60 fps) — defined in `scripts/constants/constants.gml`.

Flow: `triggerEncounter("key")` → `oEncounterController` → `oMinigameHost` spawns the manager object → manager runs → calls `encounter_ref.returnFromMinigame(result)` → back to overworld.

---

## Files to create for a new minigame named `oMG_Foo`

```
objects/oMG_Foo/Create_0.gml
objects/oMG_Foo/Step_0.gml
objects/oMG_Foo/Draw_64.gml      ← GUI draw event
objects/oMG_Foo/oMG_Foo.yy

objects/oFooChild/Create_0.gml
objects/oFooChild/Step_0.gml     ← only if child needs step logic
objects/oFooChild/Draw_0.gml     ← regular draw (world space)
objects/oFooChild/oFooChild.yy
```

**Also modify:**
- `scripts/encounter_registry/encounter_registry.gml` — add entry under `initEncounterRegistry()`
- `Watashi o aishite.yyp` — add folder + resource entries (see below)

---

## .yy event type codes

| Event | eventType | eventNum |
|-------|-----------|----------|
| Create | 0 | 0 |
| Step (regular) | 3 | 0 |
| Draw (world) | 8 | 0 |
| Draw GUI | 8 | 64 |

Manager uses Create + Step + Draw GUI (8,64).  
Child objects use Create + Draw (8,0), plus Step (3,0) if they have their own logic.

---

## .yy template for a manager object

```json
{
  "$GMObject":"",
  "%Name":"oMG_Foo",
  "eventList":[
    {"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":0,"eventType":0,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},
    {"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":0,"eventType":3,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},
    {"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":64,"eventType":8,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},
  ],
  "managed":true,
  "name":"oMG_Foo",
  "overriddenProperties":[],
  "parent":{"name":"foo","path":"folders/minigames/foo.yy",},
  "parentObjectId":null,
  "persistent":false,
  "physicsAngularDamping":0.1,"physicsDensity":0.5,"physicsFriction":0.2,
  "physicsGroup":1,"physicsKinematic":false,"physicsLinearDamping":0.1,
  "physicsObject":false,"physicsRestitution":0.1,"physicsSensor":false,
  "physicsShape":1,"physicsShapePoints":[],"physicsStartAwake":true,
  "properties":[],"resourceType":"GMObject","resourceVersion":"2.0",
  "solid":false,"spriteId":null,"spriteMaskId":null,"visible":true,
}
```

---

## Contract variables (required in every manager Create)

```gml
state         = MG_FooState.COUNTDOWN;   // enum with at least COUNTDOWN, PLAYING, RESOLVE
result        = undefined;
encounter_ref = undefined;               // set by oMinigameHost before first step
context       = {};

resolve_timer = 0;
timer         = 0;
countdown_dur = 90;   // 1.5 s countdown before gameplay
elapsed_time  = 0;

title_text  = "Your title!";
result_text = "";

function endGame(_success) {
    // destroy child refs
    result        = { success: _success, timestamp: current_time };
    result_text   = _success ? "WIN TEXT" : "FAIL TEXT";
    state         = MG_FooState.RESOLVE;
    resolve_timer = 0;
}
```

---

## Required Step pattern (top of every manager Step)

```gml
elapsed_time++;

// RESOLVE must be first
if (state == MG_FooState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// COUNTDOWN
if (state == MG_FooState.COUNTDOWN) {
    timer++;
    if (timer >= countdown_dur) { state = MG_FooState.PLAYING; }
    exit;
}

// PLAYING logic here...
if (elapsed_time > YOUR_TIME_LIMIT) { endGame(false); }
```

---

## Required Draw_64 pattern

```gml
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
draw_set_halign(fa_center);
draw_set_color(c_white);
draw_text(_gw div 2, 20, title_text);

// Countdown hint, gameplay HUD, debug overlay, result overlay...

if (state == MG_FooState.RESOLVE) {
    draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(result.success ? c_lime : c_red);
    draw_text(_gw div 2, _gh div 2, result_text);
    draw_set_color(c_white); draw_set_valign(fa_top);
}
draw_set_halign(fa_left);
```

---

## encounter_registry.gml entry

```gml
foo: {
    obj: oMG_Foo,
    duration: 600,   // max playtime estimate; watchdog = duration × 2
    difficulty: 2,
    tags: ["tag1", "tag2"],
    name: "Display Name"
}
```

File: `scripts/encounter_registry/encounter_registry.gml`

---

## .yyp additions (Watashi o aishite.yyp)

**In `Folders` array** (after the last minigame folder sibling):
```json
{"$GMFolder":"","%Name":"foo","folderPath":"folders/minigames/foo.yy","name":"foo","resourceType":"GMFolder","resourceVersion":"2.0",},
```

**In `resources` array** (alphabetical order):
```json
{"id":{"name":"oFooChild","path":"objects/oFooChild/oFooChild.yy",},},
{"id":{"name":"oMG_Foo","path":"objects/oMG_Foo/oMG_Foo.yy",},},
```

---

## Existing minigames (as reference)

| Object | Mechanic | Child objects | Input |
|--------|----------|---------------|-------|
| `oMG_Baseball` | timing — swing bat at ball | `oBatter`, `oBaseball` | keyboard |
| `oMG_Rhythm` | rhythm — hit lane notes | `oRhythmLane`, `oRhythmNote`, `oRhythmChibi` | UP/DOWN + SPACE |
| `oMG_Cafeteria` | balance tray, dodge students | `oCafeteriaGirl`, `oCafeteriaStudent` | LEFT/RIGHT |
| `oMG_Classroom` | stealth — pass note past teacher | `oClassroomStudent`, `oClassroomTeacher`, `oClassroomClassmate` | LEFT/RIGHT |
| `oMG_Kiss` | stealth hold — kiss while teachers look away | `oKissGirl`, `oKissBoy`, `oKissTeacher` | mouse hold |

`#macro` constants defined in a manager Create event are **global** — child objects can read them freely (used by oKissTeacher to read `KISS_T_*` phase macros).

---

## Macros defined by each minigame (to avoid collisions)

- oMG_Classroom: `TEACHER_AWAY`, `TEACHER_WARNING`, `TEACHER_LOOKING`, `TEACHER_TURNING`
- oMG_Kiss: `KISS_T_WALKING`, `KISS_T_WARNING`, `KISS_T_LOOKING`, `KISS_T_TURNING`

Use a unique prefix per minigame for all `#macro` names.
