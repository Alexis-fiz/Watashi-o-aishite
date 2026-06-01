# FEATURE_SPEC: Capture Flows Validation
## Targeting + Aiming + Capture + Encounter

**Status:** Ready for Claude implementation
**Priority:** 🔴 CRITICAL (unblocks minigame work)
**Estimated Size:** L (3-4 days)
**Target Completion:** Before minigame framework sprint

---

## 📋 Feature Overview

Implement and validate **two capture flows**:

1. **Happy Path:** Boy captured directly (no rival girls nearby)
2. **Contested Path:** Girls join, player must click-spam progress bar to win

Both flows converge into **minigame encounter trigger**.

---

## 🎮 Flow Diagrams

### Flow 1: Happy Path (No Rivals)

```
[School Room]
Player movement (PlayerStateFree)
   ↓
[Aiming]
Player aims at boy with mouse
   ↓
Beam locks on boy
PlayerStateFree → PlayerStateAim
   ↓
[Accumulation]
Love beam active on target
Boy accumulates love_progress each step
love_progress += 1
   ↓
[Capture Threshold]
boy.love_progress >= boy.love_required
   ↓
[Encounter Trigger]
boy.captured = true
scr_capture_manager_trigger_encounter(boy_id)
   ↓
[Minigame]
Fade to rm_minigame
Minigame starts
```

**Duration:** ~2-3 seconds (love_required typically 150 ticks at 60 FPS)

**Victory Condition:** Boy's love_progress reaches threshold

**Key States:**
- PlayerStateFree (before aiming)
- PlayerStateAim (beam active, accumulating)
- (Minigame triggered, back to school after minigame)

---

### Flow 2: Contested Path (Rival Girls Join)

```
[School Room]
Player movement (PlayerStateFree)
   ↓
[Aiming]
Player aims at boy with mouse
   ↓
Beam locks on boy
PlayerStateFree → PlayerStateAim
   ↓
[Girl Alert Check]
Nearby girls detected (camera view check)
Girls added to boy.alerted_girls[]
scr_alert_manager_set_alert(girl, boy, join_delay, recover_time)
   ↓
[Girls Joining]
Wait join_delay steps
Girls become "joined" (alert_join_timer = 0)
   ↓
[Contest Phase]
Boy enters contest state (being_targeted = true + girl.joined = true)
PlayerStateAim → PlayerStateContest
Player now MUST click-spam to accumulate progress
PlayerStateContest shows progress bar & click hint
   ↓
[Click Spam Input]
Each click: contest_progress += click_damage
Progress bar fills: contest_progress / contest_required
   ↓
[Win Condition]
contest_progress >= contest_required (within time limit)
   ↓
[Capture Threshold]
boy.captured = true
scr_capture_manager_trigger_encounter(boy_id)
   ↓
[Minigame]
Fade to rm_minigame
Minigame starts
   ↓
[Failure Condition]
Time runs out before contest_progress filled
   ↓
[Abort]
Contest ends
Girls alerted state cleared (recovery timer starts)
PlayerStateContest → PlayerStateFree
Boy remains free
Player can retry or move on
```

**Duration:** ~4-6 seconds total (join_delay 60, contest_duration 120-180 steps)

**Victory Condition:** Player clicks fast enough to reach contest_progress threshold

**Failure Condition:** Time expires before threshold or player releases mouse

**Key States:**
- PlayerStateFree (before aiming)
- PlayerStateAim (beam active, before girls join)
- PlayerStateContest (girls joined, click-spam active)
- (Minigame triggered, back to school after minigame)

---

## 🏗️ Implementation Architecture

### Manager Pattern: `scr_capture_manager.gml`

**Purpose:** Centralize capture state, similar to `scr_alert_manager.gml`

**Functions to Implement:**

```gml
function scr_capture_manager_init(_inst) {
    // Initialize boy capture fields
    // being_targeted = false
    // love_progress = 0
    // love_required = 180 (default)
    // captured = false
    // contest_active = false
    // contest_progress = 0
    // contest_required = 60 (clicks needed)
    // contest_time_limit = 180 (steps)
}

function scr_capture_manager_start_accumulation(_boy_inst) {
    // Called when beam locks on boy
    // being_targeted = true
    // love_progress = 0 (reset if not already started)
    // Optional: trigger "target acquired" animation/SFX
}

function scr_capture_manager_check_capture_threshold(_boy_inst) {
    // Called each step during accumulation
    // Returns: true if love_progress >= love_required
}

function scr_capture_manager_start_contest(_boy_inst, _girls_array) {
    // Called when first girl joins after join_delay
    // Sets: contest_active = true
    // Sets: contest_progress = 0
    // Sets: contest_start_time = current_time
    // Optional: trigger UI "CONTEST!" animation/SFX
}

function scr_capture_manager_add_contest_progress(_boy_inst, _amount) {
    // Called each time player clicks during contest
    // Adds to contest_progress
    // Returns: true if contest_required met
}

function scr_capture_manager_end_contest(_boy_inst) {
    // Called when contest time expires or completed
    // Sets: contest_active = false
    // Clears girls' joined state if failed
}

function scr_capture_manager_trigger_encounter(_boy_inst) {
    // Called when capture complete
    // Sets: captured = true
    // Calls: oEncounterController.start_encounter(boy_id)
    // Queues: room transition to rm_minigame
}

function scr_capture_manager_reset(_boy_inst) {
    // Called when encounter completes or player moves away
    // Reset all capture state
    // being_targeted = false
    // captured = false
    // love_progress = 0
    // contest_active = false
}
```

### State Machine: `PlayerStateContest`

**Purpose:** Handle click-spam input during contested capture

**When Entered:**
- Triggered by `scr_capture_manager_start_contest()`
- Display progress bar UI
- Disable normal movement
- Enable click input detection

**State Logic:**

```gml
function PlayerStateContest() {
    // Show progress bar overlay
    draw_progress_bar();
    
    // Detect click input
    if (mouse_check_button_pressed(mb_left)) {
        var click_damage = 5;  // From constants
        scr_capture_manager_add_contest_progress(target, click_damage);
    }
    
    // Check for win
    if (scr_capture_manager_check_contest_won(target)) {
        // Boy captured, trigger encounter
        scr_capture_manager_trigger_encounter(target);
        // State will change when encounter starts (room transition)
        return;
    }
    
    // Check for timeout
    if (scr_capture_manager_check_contest_expired(target)) {
        // Lost contest, back to free
        scr_capture_manager_end_contest(target);
        current_state = PlayerStateFree;
        return;
    }
    
    // Still in contest
    // No movement allowed
}
```

**When Exited:**
- Either to minigame (capture success) or back to `PlayerStateFree` (timeout)

---

## 🎯 Happy Path Implementation

### Step 1: oSchoolBoy - Capture State Init

**File:** `objects/oSchoolBoy/Create_0.gml`

**Add:**
```gml
// Capture system
scr_capture_manager_init(id);
```

### Step 2: oSchoolBoy - Accumulation Logic

**File:** `objects/oSchoolBoy/Step_0.gml`

**Add (in existing targeted check):**
```gml
// HAPPY PATH: Boy accumulation
if (being_targeted && beam_active) {
    if (!girl_joining) {
        // Still accumulating, no contest
        sprite_index = sBoyHit;
        love_progress += 1;
        
        // Check capture threshold
        if (scr_capture_manager_check_capture_threshold(id)) {
            captured = true;
            being_targeted = false;
            scr_capture_manager_trigger_encounter(id);
        }
    }
}
```

### Step 3: PlayerStateAim - Accumulation Trigger

**File:** `scripts/player_state_aim/player_state_aim.gml`

**Add (when beam reaches target):**
```gml
if (holding_beam && scr_beam_has_reached_target(active_beam)) {
    target.being_targeted = true;
    scr_capture_manager_start_accumulation(target);
}
```

---

## 👯 Contested Path Implementation

### Step 1: Girl Join Triggers Contest

**File:** `objects/oSchoolBoy/Step_0.gml`

**Add (when first girl joins):**
```gml
// CONTESTED PATH: First girl joins
if (girl_joining && !contest_active) {
    scr_capture_manager_start_contest(id, alerted_girls);
    current_state = PlayerStateContest;  // Player needs to react!
}
```

### Step 2: PlayerStateContest - New State

**File:** `scripts/player_state_contest/player_state_contest.gml`

**Create new file with:**

```gml
function PlayerStateContest() {
    // Disable movement
    move_speed = 0;
    
    // Change aiming sprite (different pose)
    sprite_index = sContesting;  // New sprite showing effort
    
    // Detect click input
    if (mouse_check_button_pressed(mb_left)) {
        var click_damage = 5;
        scr_capture_manager_add_contest_progress(target, click_damage);
        
        // Optional: Visual feedback on click
        // show_debug_message("Click! Progress: " + string(target.contest_progress));
    }
    
    // Check win
    if (scr_capture_manager_check_contest_won(target)) {
        target.captured = true;
        scr_capture_manager_trigger_encounter(target);
        // Encounter system will trigger room transition
        return;
    }
    
    // Check timeout
    if (scr_capture_manager_check_contest_expired(target)) {
        scr_capture_manager_end_contest(target);
        target.being_targeted = false;
        current_state = PlayerStateFree;
        target = noone;
        return;
    }
}
```

### Step 3: Player Draw - Contest UI

**File:** `objects/oPlayer/Draw_0.gml`

**Add (draw UI when in contest):**

```gml
if (current_state == PlayerStateContest && target != noone) {
    // Draw progress bar
    var bar_x = 100;
    var bar_y = 50;
    var bar_width = 400;
    var bar_height = 30;
    
    draw_set_color(c_black);
    draw_rectangle(bar_x, bar_y, bar_x + bar_width, bar_y + bar_height, false);
    
    var progress = target.contest_progress / target.contest_required;
    draw_set_color(c_red);
    draw_rectangle(bar_x, bar_y, bar_x + (bar_width * progress), bar_y + bar_height, false);
    
    draw_set_color(c_white);
    draw_text(bar_x + 10, bar_y + 5, "CLICK SPAM: " + string(round(progress * 100)) + "%");
}
```

---

## 📊 Constants to Add

**File:** `scripts/constants/constants.gml`

**Add:**

```gml
// Capture / Accumulation
#define LOVE_PROGRESS_PER_STEP 1
#define LOVE_REQUIRED_DEFAULT 180

// Contest / Click-Spam
#define CONTEST_CLICK_DAMAGE 5
#define CONTEST_REQUIRED 60
#define CONTEST_TIME_LIMIT 180  // steps

// UI
#define PLAYER_CONTEST_SPRITE "sContesting"  // New sprite needed
```

---

## ✅ Acceptance Criteria

### Happy Path (No Rivals)
- [ ] Player can aim at boy without rivals nearby
- [ ] Beam locks, love_progress accumulates
- [ ] After ~3 seconds, boy captured automatically
- [ ] Encounter system triggered
- [ ] Minigame room loads
- [ ] No girls involved

### Contested Path (Rivals Join)
- [ ] Player aims at boy with nearby rivals
- [ ] Girls alert and join
- [ ] PlayerStateContest automatically entered
- [ ] Progress bar displayed on screen
- [ ] Each click adds progress
- [ ] After ~60 clicks, boy captured
- [ ] Encounter system triggered
- [ ] Minigame room loads
- [ ] If timeout: Contest ends, boy remains free, girls reset to wandering

### Integration
- [ ] Both paths converge to same encounter system
- [ ] No regressions in existing systems (movement, aiming, alert)
- [ ] Constants used, no magic numbers
- [ ] Code follows patterns from `.instructions.md`
- [ ] No debug logs in production code

### Testing Checklist
- [ ] Test happy path solo (no rivals spawn)
- [ ] Test contested path (spawn girl manually if needed)
- [ ] Test time-out (wait in contest, see timeout)
- [ ] Test rapid-fire clicking (spam clicks, should fill bar)
- [ ] Test encounter transition (minigame loads after capture)
- [ ] Test returning from minigame (back to school, can move)

---

## 🐛 Common Issues & Solutions

### Issue: Girls don't join
**Check:**
- Are girls in camera view? → Check with camera bounds
- Is join_delay set correctly? → Verify in oSchoolBoy
- Did alert_manager get called? → Check scr_alert_manager_set_alert

### Issue: Progress bar doesn't show
**Check:**
- Is PlayerStateContest being entered? → Add debug log
- Is Draw_0.gml being called? → Check sprite_index during contest
- Are coordinates right? → Adjust bar_x, bar_y if off-screen

### Issue: Clicks not registering
**Check:**
- Is mouse_check_button_pressed correct? → Use mb_left, not "left"
- Is state actually PlayerStateContest? → Add debug message
- Is target valid? → Check target != noone before accessing

### Issue: Contest doesn't end after timeout
**Check:**
- Is scr_capture_manager_check_contest_expired() being called? → Trace in Step
- Is contest_time_limit set? → Verify constant
- Is timer being incremented? → Check manager logic

---

## 📝 Code Review Points (Before Submitting to Claude)

- [ ] Both flows use state machine (not scattered if statements)
- [ ] capture_manager functions centralize state (not direct writes)
- [ ] All magic numbers moved to constants
- [ ] No debug logs left in production code
- [ ] PlayerStateContest is a function (like PlayerStateFree, PlayerStateAim)
- [ ] Existing systems not affected (movement, aiming, alert)
- [ ] Comments explain "why", not "what"
- [ ] Follows patterns from existing code (alert manager, state machines)

---

## 🚀 How to Share This With Claude

**Format:**

```
Feature: Capture Flows Validation (Happy Path + Contested)

Docs to Reference:
- .instructions.md (architecture principles)
- 02_TECHNICAL_ARCHITECTURE.md (state machines, patterns)
- 03_GAMEPLAY_SYSTEMS.md (capture system section)
- FEATURE_SPEC: Capture Flows Validation (this file)

Implementation Tasks:
1. Create scr_capture_manager.gml with manager functions
2. Create PlayerStateContest state machine
3. Add capture state init to oSchoolBoy.Create
4. Add accumulation logic to oSchoolBoy.Step
5. Add contest trigger to oSchoolBoy.Step
6. Add encounter trigger to PlayerStateAim
7. Add UI drawing to oPlayer.Draw
8. Add constants to constants.gml

Acceptance:
✅ Happy path works (beam → auto-capture in ~3 seconds)
✅ Contested path works (beam → girls join → click-spam → capture)
✅ Both lead to minigame encounter trigger
✅ No regressions in movement/aiming/alert systems

Reference Code Patterns:
- scr_alert_manager.gml (manager pattern)
- PlayerStateFree / PlayerStateAim (state machine pattern)
```

