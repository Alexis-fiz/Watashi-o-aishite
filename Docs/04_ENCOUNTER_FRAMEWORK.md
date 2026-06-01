# 04_ENCOUNTER_FRAMEWORK.md
## Minigame Encounter System

This document outlines the architecture for rapidly creating, dispatching, and resolving minigames in **LOVE BEAM: PETAL PANIC**.

---

## 🎮 Encounter Overview

### What is an Encounter?
An **encounter** is a 2-6 second minigame that plays when the player locks a boy with the Love Beam.

**Encounter Lifecycle:**
```
Player locks on boy
   ↓
Love beam reaches target
   ↓
Encounter triggered
   ↓
Fade to minigame room (rm_minigame)
   ↓
Minigame instance created
   ↓
Player completes minigame (win/lose)
   ↓
Result stored
   ↓
Fade back to school room
   ↓
Apply result (capture or retry)
```

---

## 🏗️ Encounter System Architecture

### oEncounterController (Singleton)
**Purpose:** Central dispatcher for all encounters.

**Responsibilities:**
- Maintain minigame registry
- Dispatch minigames based on target
- Track encounter state
- Return results to school room
- Handle transitions

**Key Variables:**
```gml
current_minigame      // Active minigame instance or struct
current_target_boy    // Boy being captured
minigame_registry     // ds_map of available minigames
encounter_state       // enum: IDLE, RUNNING, COMPLETE
encounter_result      // struct: {win: bool, points: int, ...}
```

### Minigame Base Structure

All minigames should follow this template:

```gml
// Minigame object (e.g., mg_rhythm_tap)

Create:
    // Initialize minigame state
    timer = 0;
    max_timer = 300;  // 5 seconds at 60 FPS
    score = 0;
    status = MINIGAME_RUNNING;  // RUNNING, WON, LOST

Step:
    // Update minigame logic
    timer++;
    
    if (timer >= max_timer) {
        status = check_win_condition();
    }

Draw:
    // Render minigame UI
    draw_self();
    draw_score();
    draw_timer();

Cleanup:
    // Signal completion
    var result = {
        win: (status == MINIGAME_WON),
        score: score,
        time: timer,
        target_boy: oEncounterController.current_target_boy
    };
    oEncounterController.complete_encounter(result);
    instance_destroy();
```

---

## 📋 Minigame Categories

### 1. Rhythm Games
**Concept:** Tap keys/click in time with music.

**Duration:** 3-4 seconds

**Difficulty Variance:**
- Easy: 4 taps, slow BPM
- Medium: 8 taps, medium BPM
- Hard: 16 taps, fast BPM

**Victory Condition:** Hit timing window on each tap

**Example Minigames:**
- Heart tap sequence
- Rhythm dance battle
- Drumming duet

---

### 2. Tracing Games
**Concept:** Draw/trace paths (hearts, arrows, etc.) on screen.

**Duration:** 4-5 seconds

**Difficulty Variance:**
- Easy: Simple path (circle, line)
- Medium: Moderate path (spiral, zigzag)
- Hard: Complex path (heart, signature)

**Victory Condition:** Trace accuracy > 70%

**Example Minigames:**
- Draw a heart in notebook
- Trace love letter signature
- Doodle on desk

---

### 3. Communication Games
**Concept:** Text/note passing under time pressure.

**Duration:** 3-4 seconds

**Difficulty Variance:**
- Easy: Choose 1 of 3 messages
- Medium: Choose 1 of 5 messages
- Hard: Type message from memory

**Victory Condition:** Correct message chosen

**Example Minigames:**
- Pass secret note (choose right message)
- Whisper compliment (copy phrase)
- Send text emoji (match sequence)

---

### 4. Evasion Games
**Concept:** Avoid obstacles while moving toward goal.

**Duration:** 4-6 seconds

**Difficulty Variance:**
- Easy: Slow moving obstacles, wide gaps
- Medium: Normal speed obstacles
- Hard: Fast obstacles, narrow gaps

**Victory Condition:** Reach goal without collision

**Example Minigames:**
- Sneak past teacher in hallway
- Dodge falling books from locker
- Sprint to classroom without being seen

---

### 5. Logic Games
**Concept:** Solve puzzle quickly.

**Duration:** 5-8 seconds

**Difficulty Variance:**
- Easy: 3-digit code, 3 tries
- Medium: 4-digit code, 2 tries
- Hard: 5-digit code, 1 try

**Victory Condition:** Solve puzzle before timeout

**Example Minigames:**
- Guess locker combination
- Memory pattern recall
- Quick math problems
- Symbol sequence

---

### 6. Balance Games
**Concept:** Maintain equilibrium while moving.

**Duration:** 4-5 seconds

**Difficulty Variance:**
- Easy: Large tray, slow items
- Medium: Normal tray, medium speed
- Hard: Small tray, fast items

**Victory Condition:** Don't drop food/items

**Example Minigames:**
- Carry cafeteria tray (move without spilling)
- Balance books while walking
- Hold umbrella in wind

---

### 7. Speed Games
**Concept:** Fast input response challenge.

**Duration:** 3-4 seconds

**Difficulty Variance:**
- Easy: 5 taps, 2 second window
- Medium: 10 taps, 1 second window
- Hard: 20 taps, 0.5 second window

**Victory Condition:** Complete all taps in time

**Example Minigames:**
- Text message speed battle
- Rapid-fire rock/paper/scissors
- Button mashing endurance

---

### 8. Competition Games
**Concept:** Head-to-head challenge against boy.

**Duration:** 4-6 seconds

**Difficulty Variance:**
- Easy: Boy slower, predictable
- Medium: Boy normal speed
- Hard: Boy faster, unpredictable

**Victory Condition:** Out-compete boy in challenge

**Example Minigames:**
- Dodgeball duel
- Basketball 1v1
- Tennis rally
- Quiz speed battle

---

### 9. Interaction Games
**Concept:** Create/maintain connection through eye contact or gesture.

**Duration:** 3-4 seconds

**Difficulty Variance:**
- Easy: Hold stare 2 seconds, boy helps
- Medium: Hold stare 3 seconds, boy neutral
- Hard: Hold stare 4 seconds, boy looks away

**Victory Condition:** Maintain eye contact without breaking

**Example Minigames:**
- Eye contact staring contest
- Smile duration challenge
- Handhold steadiness

---

### 10. Social Games
**Concept:** Navigate social interaction or conversation.

**Duration:** 4-5 seconds

**Difficulty Variance:**
- Easy: Obvious correct answer (2 choices)
- Medium: Less obvious answer (3 choices)
- Hard: Subtle answer (4 choices)

**Victory Condition:** Choose correct response

**Example Minigames:**
- Respond to pickup line
- Handle gossip interruption
- React to embarrassing moment
- Accept/decline invitation

---

## 🎯 Minigame Selection Logic

### Selection Criteria

**By Boy Type:**
```
School Boy (athletic) → Competition games favored
Nerdy Boy → Logic/speed games favored
Popular Boy → Social games favored
Shy Boy → Interaction games favored
```

**By Difficulty Floor:**
```
Floor 1 → Easy minigames only
Floor 2 → Mix of Easy/Medium
Floor 3+ → Medium/Hard/Chaos
```

**By Variety:**
```
Track last N minigames
Don't repeat same minigame twice in a row
Rotate through all categories
```

### Registry Function
```gml
scr_encounter_registry_register(
    id: "rhythm_tap_heart",
    difficulty: 1,              // 1-5 scale
    boy_type: "any",            // or specific type
    category: "rhythm",
    factory_function: mg_rhythm_tap,
    description: "Tap hearts in rhythm"
);
```

---

## 🚀 Creating a New Minigame

### Step-by-Step Template

#### 1. Create Object (e.g., `mg_dance_battle`)
```gml
/// mg_dance_battle.gml

// === CREATE ===
timer = 0;
max_timer = 240;  // 4 seconds
score = 0;
status = MINIGAME_RUNNING;

// Game-specific state
dance_sequence = [UP, DOWN, LEFT, RIGHT];
current_step = 0;
accuracy = 0;

// === STEP ===
timer++;

// Handle input (detect key presses)
if (keyboard_check_pressed(vk_up)) {
    if (current_step < array_length(dance_sequence) &&
        dance_sequence[current_step] == UP) {
        score += 10;
        current_step++;
        accuracy += 1;
    }
}

// Check win condition
if (current_step >= array_length(dance_sequence)) {
    status = MINIGAME_WON;
}

if (timer >= max_timer && current_step < array_length(dance_sequence) * 0.75) {
    status = MINIGAME_LOST;
}

// === DRAW ===
draw_set_color(c_white);
draw_text(100, 50, "FOLLOW THE DANCE");
draw_text(100, 100, "Score: " + string(score));
draw_text(100, 150, "Step: " + string(current_step) + "/" + string(array_length(dance_sequence)));

// Draw sequence visually
// ... dance arrow UI ...

// Cleanup
if (status != MINIGAME_RUNNING) {
    var result = {
        win: (status == MINIGAME_WON),
        score: score,
        time: timer,
        accuracy: accuracy
    };
    oEncounterController.complete_encounter(result);
    instance_destroy();
}
```

#### 2. Register in Minigame List
```gml
// In encounter_registry initialization
scr_encounter_registry_register(
    "dance_battle",
    2,                  // Medium difficulty
    "athletic",         // Favors athletic boys
    "competition",      // Category
    mg_dance_battle
);
```

#### 3. Test
- Call from `oEncounterController.start_encounter(boy_id)`
- Verify win/lose conditions
- Adjust timing and difficulty
- Ensure cleanup (instance_destroy, variable reset)

---

## 🔄 Encounter Flow (Technical)

### Trigger
```gml
// In PlayerStateAim.Step:
if (holding_beam && scr_beam_has_reached_target(active_beam)) {
    target.being_targeted = true;
}
```

### Dispatch
```gml
// In oSchoolBoy.Step (when captured):
if (captured) {
    oEncounterController.start_encounter(id, boy_type);
}
```

### Room Transition
```gml
// In oEncounterController:
function start_encounter(_boy_id, _boy_type) {
    current_target_boy = _boy_id;
    current_target_boy_type = _boy_type;
    
    // Select appropriate minigame
    var minigame_id = select_minigame(_boy_type);
    
    // Fade transition
    oTransition.fade_to_room(rm_minigame);
}
```

### Minigame Execution
```gml
// In rm_minigame:
Create:
    var minigame_factory = oEncounterController.get_minigame_factory();
    current_minigame = minigame_factory();
```

### Result Collection
```gml
// Called by minigame on completion:
oEncounterController.complete_encounter(result_struct);

// Fade back to school room
oTransition.fade_to_room(rm_school_floor1);
```

### Result Application
```gml
// In oGame (or coordinator):
if (encounter_result.win) {
    // Boy added to followers
    // Score increased
    // UI updated
} else {
    // Boy remains free
    // Retry possible
    // Difficulty unchanged
}
```

---

## 📊 Minigame Tuning Parameters

### Universal Parameters
| Parameter | Range | Purpose |
|-----------|-------|---------|
| Duration | 120-360 steps | Game length (2-6 sec) |
| Difficulty | 1-5 | Scaling curve |
| Input speed | 0.5-2x | Reaction requirement |
| Visual feedback | on/off | Accessibility |

### Category-Specific
**Rhythm:** BPM, tap window tolerance
**Tracing:** Path complexity, accuracy threshold
**Logic:** Puzzle difficulty, time limit
**Evasion:** Obstacle speed, gap size
**Speed:** Input count, time window

---

## ✅ Minigame Checklist

Before deploying a new minigame:

- [ ] Object created with standard Create/Step/Draw
- [ ] Win condition clearly defined
- [ ] Lose condition clearly defined
- [ ] Visual feedback on input (success/failure)
- [ ] Audio feedback (success/failure sound)
- [ ] Cleanup in instance_destroy()
- [ ] Result struct created correctly
- [ ] Registered in minigame registry
- [ ] Tested with multiple boy types
- [ ] Tested with UI scaling (1x, 2x zoom)
- [ ] Tested on target difficulty
- [ ] Timing balanced (not too easy, not unfair)

---

## 🎨 Minigame UI Standards

### Common Elements
- **Title bar** — "DANCE BATTLE" (top center)
- **Score display** — Current points
- **Timer** — Remaining time or countdown
- **Input hint** — Show required input (e.g., "PRESS UP")
- **Visual feedback** — Color flash or animation on input
- **Result screen** — Win/lose + score (before fade)

### Color Coding
- **Green** — Success/correct
- **Red** — Failure/incorrect
- **Yellow** — Warning/time low
- **White** — Neutral/feedback

### Font & Scale
- **Title:** Large (48pt), bold
- **Score:** Medium (32pt), monospace
- **Input hint:** Medium (24pt), bright
- **Result:** Large (48pt), bold

---

## 🐛 Common Minigame Issues

### Issue: Input not registering
- Check keyboard_check() vs keyboard_check_pressed()
- Verify correct key constants (vk_up, ord("A"), etc.)
- Ensure input is read in Step, not Create

### Issue: Timer runs wrong duration
- Verify max_timer is set correctly
- Confirm room speed is 60 FPS
- Check if timer continues after win/lose

### Issue: Result not returned
- Ensure oEncounterController.complete_encounter() is called
- Verify result struct has required fields
- Check instance_destroy() happens after result sent

### Issue: Cleanup not working
- Instance not destroying properly → check for circular references
- Variables lingering → reset on Create
- Test in isolation first (create in separate room)

