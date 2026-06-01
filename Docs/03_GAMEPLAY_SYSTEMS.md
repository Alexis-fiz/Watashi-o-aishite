# 03_GAMEPLAY_SYSTEMS.md
## Gameplay Systems Design

This document details the core interactive systems that drive **LOVE BEAM: PETAL PANIC**.

---

## 🕹️ Movement System

### Player Input
```
A or ← → Move left
D or → → Move right
Mouse  → Aim beam direction
Hold LMB → Fire/sustain beam
```

### Implementation

#### PlayerStateFree (Movement & Aiming)
**Purpose:** Player can move freely and aim at targets.

**Responsibilities:**
- Read A/D input
- Apply acceleration/deceleration
- Check for wall collisions
- Update sprite (idle vs walking)
- Detect hover target (collision point)
- Switch to `PlayerStateAim` when beam active on valid target

**State Entry Conditions:**
- Game start
- Beam canceled
- Target lost

**State Exit Conditions:**
- Mouse hovers over boy + holding_beam active

#### PlayerStateAim (Targeting)
**Purpose:** Player has locked onto a target boy.

**Responsibilities:**
- Move speed = 0 (frozen in place)
- Update aiming sprite
- Create/update beam toward target
- Force target's facing direction (turn toward beam)
- Pause target's movement (movement_pause_timer = 50)
- Check if beam reached target (trigger encounter)
- Handle aim loss (different target or no target)

**State Entry Conditions:**
- Hover target exists + holding_beam

**State Exit Conditions:**
- Holding_beam = false
- Target moved out of hover zone
- Beam reached target (→ encounter)

#### Movement Tuning
| Variable | Default | Tune For |
|----------|---------|----------|
| `move_speed_run` | 3.5 | Player responsiveness |
| `accel` | 0.15 | Feel of acceleration |
| Sprint multiplier | 1.5 | Shift key boost |
| Beam-frozen time | 50 steps | Reaction window |

---

## 💘 Love Beam System

### Beam Mechanics

#### What It Does
1. **Targeting confirmation** — Shows which boy is targeted
2. **Tension builder** — Creates competition moment
3. **Encounter trigger** — Initiates minigame

#### What It Doesn't Do
- One-shot capture (replaced by minigame)
- Instant damage (only engagement)

### Beam Lifecycle

#### Creation (PlayerStateAim)
```gml
if (!instance_exists(active_beam)) {
    active_beam = instance_create_layer(x, y, "FX", oBeam);
    active_beam.target = target;
    active_beam.owner = id;
}
```

#### Travel (oBeam.Step)
```
Current position: travel toward target
Distance check: scr_beam_has_reached_target()
On reach: flag for encounter
```

#### Detection
```gml
scr_beam_has_reached_target(beam)
// Returns: distance(beam.x, beam.y, target.x, target.y) < BEAM_REACH
// Constant: LOVE_BEAM_REACH = 50 pixels
```

#### Encounter Trigger (PlayerStateAim.Step)
```gml
if (holding_beam && scr_beam_has_reached_target(active_beam)) {
    target.being_targeted = true;
}
```

#### Cancellation
```gml
// When beam canceled (stop holding or target lost):
instance_destroy(active_beam);
active_beam = noone;
```

### Beam Visual
- **Color:** Bright pink/red gradient
- **Width:** Varies with power
- **Glow:** Subtle shimmer effect
- **Target highlight:** Pulses when locked

---

## 🎯 Targeting System

### Mechanics

#### Target Detection
```gml
// Continuous check in PlayerStateFree
var hover_target = collision_point(
    mouse_x, mouse_y, oSchoolBoy, true, true
);

if (hover_target != noone) {
    target = hover_target;
}
```

#### Valid Targets
- **oSchoolBoy instances only**
- Must be on-screen or near-screen
- May be contested by rival girls

#### Target Loss
- Mouse moves away from boy
- Boy moves too far
- Beam canceled (manually or forced)

---

## 👯 Rival Girl System

### Girl Behavior States

#### Wandering (Default)
```
State: !alerted && alert_recover_timer <= 0

Behavior:
├── Pick random target_x within wander_radius
├── Move toward target at move_speed
├── Pause randomly (wait_timer)
└── Loop

Movement:
├── home_x = spawn position
├── wander_radius = 350 pixels
├── move_speed = 1.5 px/step
└── wait_timer = random(20, 60)
```

#### Alerted
```
State: alerted == true

Triggered by: oSchoolBoy being_targeted + beam active

Behavior:
├── Movement freezes
├── Face alert_target (boy)
├── Count down alert_join_timer
├── When timer = 0 → joined = true
└── Repeat until alerted = false

Timings:
├── alert_join_timer = join_delay (from boy)
├── alert_recover_timer = 60 steps (cooldown)
└── Default join_delay = varies by boy type
```

#### Joined
```
State: joined == true

Status: Girl is now contesting for the boy

Behavior:
├── Face the target boy
├── Wait for encounter outcome
└── If boy captured, move to followers array
```

### Alert Manager (Separation of Concerns)

**All alert state changes go through:**
```gml
scr_alert_manager_set_alert(girl_inst, target_boy, join_delay, recover_time)
    → Sets alerted = true
    → Sets alert_target = boy
    → Sets alert_join_timer = join_delay
    → Sets alert_recover_timer = recover_time

scr_alert_manager_clear_alert(girl_inst)
    → Sets alerted = false
    → Sets alert_target = noone
    → Resets timers
```

**Why this matters:**
- Single source of truth for alert logic
- Easy to tune timing values
- Prevents invalid state combinations
- Centralized debugging

### Girl Types

| Type | Join Delay | Special Trait |
|------|-----------|---------------|
| Standard | 60 | Steady competitor |
| Aggressive | 40 | Fast to join |
| Defensive | 80 | Protective |
| Unpredictable | 50-70 | Random behavior |

---

## 🧪 Capture System

### Boy Capture Flow

#### Phase 1: Targeting
```
Player aims + holds beam
   ↓
Girl proximity check: nearby girls added to alerted_girls[]
   ↓
All nearby girls set to alerted
   ↓
Girls count down join timers
```

#### Phase 2: Joining
```
Alert join timer expires
   ↓
Girl.joined = true (now contested)
   ↓
Boy transitions to sBoyHit sprite
   ↓
love_progress accumulates (+=1 per step)
```

#### Phase 3: Encounter
```
Boy.love_progress >= love_required
   ↓
captured = true
   ↓
Encounter initiated
   ↓
Enter minigame (rm_minigame)
```

#### Phase 4: Result
```
Minigame completed (win/lose)
   ↓
Result struct returned to room
   ↓
If win: boy moves to oPlayer.followers[]
   ↓
Boy instance destroyed
   ↓
Return to school room
```

### Capture Tuning
| Variable | Default | Tune For |
|----------|---------|----------|
| `love_required` | 180 | Time-to-capture feel |
| `join_delay` | 60 | Reaction window |
| `alert_recover_timer` | 60 | Girl cooldown |
| `movement_pause_timer` | 50 | Boy freeze duration |

---

## 📍 Lane System

### Purpose
Maintain arcade clarity by using fixed lane positions instead of free 2D movement.

### Lane Layout (Y Positions)
```
Lane 5 (Top)     → y = base_y + (LANE_SPACING * 4)  → Boys
Lane 4           → y = base_y + (LANE_SPACING * 3)  → Rival Girls
Lane 3 (Center)  → y = base_y + (LANE_SPACING * 2)  → Player + Teachers
Lane 2           → y = base_y + (LANE_SPACING * 1)  → Rival Girls
Lane 1 (Bottom)  → y = base_y + (LANE_SPACING * 0)  → Boys
```

### Lane Constants
```gml
LANE_SPACING = 80         // pixels between lanes
PLAYER_INDEX = 3          // Player lane (center)
BOY_LANES = [1, 5]        // Top & bottom
GIRL_LANES = [2, 4]       // Above/below player
```

### Function
```gml
scr_set_lane(instance_id, lane_number)
    // Places instance at: base_y + (LANE_SPACING * lane_number)
```

### Usage
```gml
// In oPlayer.Create or respawn:
scr_set_lane(id, PLAYER_INDEX);

// In spawner:
scr_set_lane(boy_instance, choose(1, 5));
scr_set_lane(girl_instance, choose(2, 4));
```

---

## 🏫 Floor & Difficulty System

### Floor Progression

#### Floor 1 (Introduction)
```
Spawn rate: 1 boy per 5 seconds
Girl count: 1-2 active
Teacher threat: Low
Minigame difficulty: Easy
Time limit: None (first clear)
```

#### Floor 2 (Escalation)
```
Spawn rate: 1 boy per 3 seconds
Girl count: 2-3 active
Teacher threat: Medium
Minigame difficulty: Medium
Time limit: 2 minutes to reach capture goal
```

#### Floor 3+ (Chaos)
```
Spawn rate: 1 boy per 2 seconds
Girl count: 3-4 active
Teacher threat: High
Minigame difficulty: Hard
Time limit: 1 minute per capture
```

---

## ⏱️ Timing & Pacing

### Game Loop Timing
```
Step: 60 FPS (1 step = ~16.67ms)

Action Timings:
├── Beam reach target: 20-40 steps
├── Girl alert join: 40-80 steps
├── Love progress accumulation: ~180 steps (3 seconds)
├── Minigame duration: 120-360 steps (2-6 seconds)
└── Encounter transition: 30-60 steps
```

### Player Reaction Time
- Average human reaction: 200-250ms
- Alert join timer: 40-80 steps (666-1333ms)
- Enough time to react, but quick

### Pacing Goals
- Action every 1-3 seconds
- No dead time between targets
- Difficulty ramps smoothly
- Escalation feels earned, not punishing

---

## 🎮 Input Responsiveness

### Aiming Responsiveness
- Mouse input: Instant 1:1 mapping
- No acceleration curves
- Raw pixel-to-angle conversion

### Movement Responsiveness
- A/D: Smooth acceleration
- Lerp factor: 0.15
- Feel: Arcade/snappy (not floaty)

### Beam Fire
- Hold LMB: Instant beam creation
- Release: Instant beam destruction
- No charge time (pure hold = engagement)

---

## 🎯 Difficulty Knobs

### Easy Adjustments (Tuned Without Code Change)
1. **LOVE_BEAM_REACH** — How close beam must be
2. **ALERT_JOIN_DELAY** — Girl response time
3. **LOVE_PROGRESS_PER_STEP** — Accumulation rate
4. **GIRL_SPAWN_RATE** — How often new girls spawn
5. **TEACHER_PATROL_SPEED** — Hazard threat level

### Moderate Adjustments (New constants/configs)
1. Girl behavior variations by type
2. Minigame difficulty curve
3. Floor progression parameters

### Large Adjustments (Architecture change)
1. Lane system variants
2. Beam mechanics overhaul
3. Capture system redesign

