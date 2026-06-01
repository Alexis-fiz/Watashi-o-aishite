# 02_TECHNICAL_ARCHITECTURE.md
## GameMaker Technical Foundation

This document outlines the architecture for **LOVE BEAM: PETAL PANIC**, emphasizing **state machines**, **separation of concerns**, and **modular design patterns**.

---

## 🏗️ Core Architecture Principles

### 1. State Machines (Primary Pattern)
All major systems use **explicit state machines** rather than boolean flags.

**Benefits:**
- Clear, readable state flow
- Prevents invalid state combinations
- Easy to debug state transitions
- Scales well with complexity

**Example Structure:**
```
function PlayerStateFree() { ... }
function PlayerStateAim() { ... }
function PlayerStateMinigame() { ... }
```

### 2. Separation of Concerns
Each system owns its data and logic:
- **Player System** — Movement, aiming, state
- **Alert System** — Girl alerting, targeting, join timing
- **Encounter System** — Minigame dispatch, rewards
- **Lane System** — Position management, collision
- **Camera System** — Viewport, following

### 3. Manager/Coordinator Pattern
**Coordinators** handle communication between independent systems:
- `oEncounterController` — Dispatches minigames
- `oGame` — Main game flow coordinator
- `oRoomBootstrap` — Room initialization

### 4. Data Serialization (Foundation Ready)
The `oSerializable` base exists for:
- Saving game state
- Testing data persistence
- Recording replays

---

## 📁 File Structure

```
objects/
├── oSerializable/          # Base class for saveable entities
├── oCamera/                # Camera controller
├── oGame/                  # Main game coordinator
├── oRoomBootstrap/         # Room startup logic
├── oEncounterController/   # Minigame dispatch
├── oPlayer/                # Player entity
├── oSchoolBoy/             # Targetable boy entity
├── oSchoolGirl/            # Rival girl entity
├── oBeam/                  # Love beam projectile
├── oTransition/            # Screen transition effects
├── oWall/                  # Collision geometry
├── oSchool/                # Parent object (rarely used directly)
├── oPosters/               # Environmental decoration
└── ...

scripts/
├── constants/
│   └── constants.gml       # Game tuning constants
├── alert/
│   └── scr_alert_manager.gml      # Alert state centralization
├── player_functions/
│   └── scr_*_functions.gml        # Player utility functions
├── player_state_aim/
│   └── player_state_aim.gml       # Aiming state machine
├── player_state_free/
│   └── player_state_free.gml      # Movement state machine
├── playerStateBeam/
│   └── playerStateBeam.gml        # Beam firing state machine
├── PlayerStateLoveAttack/
│   ├── player_state_love_attack.gml
│   └── scr_*_helper.gml           # Love attack utilities
├── encounter_utils/
│   └── scr_encounter_*.gml        # Encounter system helpers
├── encounter_registry/
│   └── scr_encounter_registry.gml # Minigame registration
├── minigame_guide/
│   └── scr_minigame_*.gml         # Minigame factory functions
├── minigame_utils/
│   └── scr_minigame_*.gml         # Minigame utilities
├── floors_data/
│   └── scr_floor_*.gml            # Floor configuration
└── utils/
    └── scr_*.gml                   # General utilities
```

---

## 👤 Player System

### Architecture
```
oPlayer (Main Entity)
├── current_state (State Machine)
│   ├── PlayerStateFree()       → Movement & aiming
│   ├── PlayerStateAim()        → Targeting & beam fire
│   ├── PlayerStateBeam()       → Active beam handling
│   └── PlayerStateLoveAttack() → Minigame engagement
├── followers[]                 → Captured boys
├── active_beam                 → Current beam instance
└── holding_beam               → Input flag
```

### State Transitions
```
PlayerStateFree
   ↓ (Mouse on target + holding_beam)
PlayerStateAim
   ↓ (Beam reaches target)
PlayerStateBeam / PlayerStateLoveAttack
   ↓ (Encounter completes or beam canceled)
PlayerStateFree
```

### Update Loop (Create)
```gml
// Step event calls current_state()
current_state = function() {
    // Default: PlayerStateFree()
};

Step:
    current_state();  // Polymorphic call
```

### Key Variables
| Variable | Type | Purpose |
|----------|------|---------|
| `x, y` | real | Position |
| `move_speed` | real | Current speed |
| `move_speed_run` | real | Base run speed |
| `facing` | real | Direction (-1 or 1) |
| `current_state` | function | Active state machine |
| `target` | instance | Current target boy |
| `active_beam` | instance | Beam instance |
| `holding_beam` | bool | Input state |
| `followers[]` | array | Captured boys |

---

## 🎯 Alert System (Rival Girls)

### Architecture
```
oSchoolGirl (Individual Girl)
├── Wander State (home_x ± wander_radius)
├── Alert State
│   ├── Recovery Timer (alert_recover_timer)
│   ├── Join Timer (alert_join_timer)
│   └── Target Tracking (alert_target)
└── Joined State (participates in contest)

oSchoolBoy (Target)
├── being_targeted (bool)
├── alerted_girls[] (array of girls)
├── join_delay (timer before girls join)
└── love_progress (accumulation toward capture)
```

### Key Functions (Separation of Concerns)
All alert state changes go through **centralized manager**:
```gml
scr_alert_manager_init(_inst)              // Initialize fields
scr_alert_manager_set_alert(_inst, ...)    // Apply alert
scr_alert_manager_clear_alert(_inst)       // Clear alert
scr_alert_manager_update(_inst)            // Update timers & state
```

### Alert Flow
```
Boy targeted (beam on target)
   ↓
oSchoolBoy checks proximity, builds alerted_girls[]
   ↓
scr_alert_manager_set_alert() on all nearby girls
   ↓
Girl enters alert state, counts down alert_join_timer
   ↓
alert_join_timer reaches 0 → joined = true
   ↓
Girl faces target, waits for contest or failure
   ↓
Boy captured or beam canceled
   ↓
scr_alert_manager_clear_alert() resets girl
```

---

## 💘 Love Beam System

### Architecture
```
oBeam (Projectile)
├── target (oSchoolBoy instance)
├── owner (oPlayer instance)
├── current_x, current_y (position tracking)
├── travel_speed (movement rate)
└── state (enum)
    ├── BEAM_TRAVELING
    ├── BEAM_ON_TARGET
    └── BEAM_ENDED
```

### Beam Lifecycle
1. **Created** in `PlayerStateAim` when targeting
2. **Traveling** toward target boy
3. **On Target** (proximity check `scr_beam_has_reached_target()`)
4. **Active** on target, accumulating love_progress
5. **Canceled** when beam canceled or target lost

### Key Functions
```gml
scr_beam_has_reached_target(beam)      // Distance check
scr_beam_update(beam)                  // Per-step update
scr_beam_draw(beam)                    // Visual rendering
```

---

## 🏛️ Room Architecture

### Room Bootstrap (Startup)
```
oRoomBootstrap.Create
├── Initialize constants
├── Spawn player
├── Spawn school boys/girls
├── Configure camera
└── Setup encounter system
```

### Room Types
- `rm_init` — Game initialization / title
- `rm_school_floor1` — First difficulty level
- `rm_school_floor2` — Escalated difficulty
- `rm_minigame` — Encounter space

---

## 🎮 Encounter System

### Architecture
```
oEncounterController (Singleton)
├── current_minigame (instance or struct)
├── minigame_registry (ds_map or array)
├── active_player (reference to oPlayer)
└── encounter_result {win, points, time}
```

### Encounter Flow
```
Player beam reaches target
   ↓
oEncounterController.start_encounter(boy_id)
   ↓
Room transition (rm_minigame)
   ↓
Minigame instance created & runs
   ↓
Minigame signals completion (win/lose)
   ↓
oEncounterController.end_encounter()
   ↓
Return to school room
   ↓
Update boy capture state
```

### Minigame Registry
All minigames register with:
```gml
scr_encounter_registry_register(
    minigame_id,          // Unique identifier
    difficulty,           // 1-5 scale
    target_boy_type,      // Optional filter
    minigame_function     // Callable
);
```

---

## 🛣️ Lane System

### Architecture
```
LANE_SPACING = 80  (pixels between lanes)

Lane Mapping (Y position-based):
├── Lane 5 → Boys (top)
├── Lane 4 → Rival Girls
├── Lane 3 → Player + Teachers (middle)
├── Lane 2 → Rival Girls
└── Lane 1 → Boys (bottom)

scr_set_lane(instance, lane_number)
   → Sets y position based on LANE_SPACING
```

### Function Reference
```gml
scr_set_lane(instance_id, lane_number)
    // Moves entity to lane Y position
```

### Why Lanes?
- **Arcade clarity** — No 3D depth confusion
- **Readability** — Clear visual hierarchy
- **Collision simplicity** — Same-lane checks only
- **Camera optimization** — Fixed lane heights

---

## 📸 Camera System

### Architecture
```
oCamera (Follows player horizontally)
├── follow_target (oPlayer instance)
├── viewport_width, viewport_height
├── smooth_follow_speed (lerp factor)
└── clamp_x (left/right boundaries)
```

### Behavior
- Follows player horizontally
- Locked vertical center
- Smooth lerp-based movement
- Clamps to room boundaries

---

## 🎯 Collision & Interaction

### Collision Layers
- **Player** — vs oWall (solid geometry)
- **Beam** — vs oSchoolBoy (proximity check)
- **Girls** — vs wander boundaries + clamping

### Interaction Patterns
```gml
// Proximity-based (beam targets)
collision_point(mouse_x, mouse_y, oSchoolBoy, true, true)

// Ray-cast alternatives (future enhancement)
Physics-based detection (if needed)
```

---

## 💾 Data Persistence (Ready)

### Serialization Base
```
oSerializable (parent class)
├── save() → struct of instance variables
├── load(data) → restore from struct
└── Used by: oGame, oPlayer, encounter state
```

### Future Implementation
- Save/load game sessions
- Replay recording
- Daily challenge seeds

---

## ⚙️ Configuration & Constants

### Location
`scripts/constants/constants.gml`

### Key Constants
```gml
LANE_SPACING          // Vertical spacing
PLAYER_INDEX          // Lane for player
LOVE_BEAM_SPEED       // Beam travel rate
LOVE_BEAM_REACH       // Proximity threshold
ALERT_JOIN_DELAY      // Girl response time
ALERT_RECOVERY_TIME   // Girl cooldown
```

### Tuning Workflow
1. Adjust in `constants.gml`
2. No recompile needed (constants reloaded per run)
3. Test gameplay feel
4. Lock final values

---

## 📊 Debug & Monitoring

### Built-in Debug Functions
```gml
log(message)              // Console output
scr_debug_draw()         // On-screen state
scr_debug_positions()    // Entity visualization
```

### Debug Overlays (When Needed)
- Lane boundaries
- Beam path & reach circle
- Girl alert state colors
- Collision boxes

---

## 🚀 Performance Considerations

### Instance Limits
- **Girls:** 4-6 concurrent
- **Boys:** 6-8 concurrent
- **Beams:** 1 active max
- **Transitions:** 1 per scene change

### Optimization Notes
- Use `instance_exists()` before `with()`
- Cache camera reference
- Pool beam instances (future)
- Batch draw calls

---

## 🔄 Code Review Checklist

Before committing code:
- [ ] Uses appropriate state machine (not booleans)
- [ ] Separation of concerns maintained
- [ ] Constants used (not magic numbers)
- [ ] Alert system uses manager functions
- [ ] No direct field writes outside manager
- [ ] Functions are focused & testable
- [ ] Comments explain "why", not "what"

