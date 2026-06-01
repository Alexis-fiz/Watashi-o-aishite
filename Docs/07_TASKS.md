# 07_TASKS.md
## Task Backlog & Prioritization

**Last Updated:** June 1, 2026
**Project:** LOVE BEAM: PETAL PANIC

---

## 📌 How to Use This Document

### Task States
- **[IN]** — In progress (assigned to someone, active work)
- **[TODO]** — Backlog (ready to start)
- **[BLOCKED]** — Waiting on dependency
- **[HOLD]** — Deprioritized for now
- **[DONE]** — Completed

### Priority Levels
- **🔴 CRITICAL** — Blocks playability or is core mechanic
- **🟠 HIGH** — Important for MVP, but doesn't fully block
- **🟡 MEDIUM** — Polish or optimization
- **🟢 LOW** — Nice-to-have, can defer

### Estimation
- **T-shirt sizes:** S (< 1hr), M (1-4hr), L (4-8hr), XL (8+ hr)
- **Use for rough scheduling only**

---

## 🎯 Current Sprint (Week 1 of Alpha)

### In Progress

#### [IN] Complete Encounter Dispatch System
**Priority:** 🔴 CRITICAL
**Size:** L
**Owner:** TBD
**Depends on:** None
**Blocks:** All minigame work

**Tasks:**
- [ ] Implement minigame registry (ds_map or array)
  - [ ] Add registry init in oGame.Create
  - [ ] Create scr_encounter_registry_register() function
  - [ ] Test registry with mock minigames
- [ ] Implement minigame factory pattern
  - [ ] Create scr_minigame_factory.gml
  - [ ] Handle boy-type filtering
  - [ ] Implement difficulty selection
- [ ] Complete oEncounterController logic
  - [ ] start_encounter(boy_id) fully implemented
  - [ ] Minigame spawning
  - [ ] Result collection
  - [ ] Room transition coordination
- [ ] Test full encounter flow
  - [ ] Beam → Trigger encounter ✓
  - [ ] Enter rm_minigame
  - [ ] Minigame runs (stub)
  - [ ] Return to school room
  - [ ] Result applied to game state

**Success Criteria:**
- Player can lock boy → enter minigame room → exit back to school
- No crashes during transitions
- Encounter data tracked cleanly

---

### Todo (Ready to Start)

#### [TODO] Implement First Minigame - Rhythm Tap
**Priority:** 🔴 CRITICAL
**Size:** M
**Owner:** TBD
**Depends on:** Encounter Dispatch completion
**Blocks:** Game feel validation

**Tasks:**
- [ ] Design rhythm game concept
  - [ ] Pick BPM (120-130)
  - [ ] Define tap sequence (4-6 taps)
  - [ ] Define accuracy window (timing tolerance)
- [ ] Implement mg_rhythm_tap object
  - [ ] Create in rm_minigame
  - [ ] Implement Create event (initialize state)
  - [ ] Implement Step event (input detection)
  - [ ] Implement Draw event (visual feedback)
  - [ ] Implement win/lose detection
- [ ] Add audio
  - [ ] Create/source tap sound effect
  - [ ] Create/source success/fail sound
  - [ ] Implement audio calls in Step
- [ ] Test & balance
  - [ ] Test with keyboard input
  - [ ] Adjust tap timing window
  - [ ] Verify audio plays correctly
  - [ ] Playtest difficulty (target 70% win rate)
- [ ] Register with encounter system
  - [ ] Add to minigame registry
  - [ ] Test dispatch to this minigame
  - [ ] Verify result struct returned

**Success Criteria:**
- Minigame is spawnable from encounter system
- Win/lose conditions work correctly
- Audio provides clear feedback
- First-time players can understand goal within 1 second

---

#### [TODO] Implement Second Minigame - Dodge Evasion
**Priority:** 🟠 HIGH
**Size:** M
**Owner:** TBD
**Depends on:** First minigame completion + framework validation
**Blocks:** Difficulty variety testing

**Tasks:**
- [ ] Design evasion game concept
  - [ ] Decide direction (left/right movement only)
  - [ ] Define obstacle spawn pattern
  - [ ] Define goal zone
- [ ] Implement mg_dodge_evasion object
  - [ ] Player sprite for minigame (if different)
  - [ ] Obstacle spawning logic
  - [ ] Collision detection with obstacles
  - [ ] Win/lose on objective completion or collision
- [ ] Add visual feedback
  - [ ] Highlight safe zones
  - [ ] Danger coloring on obstacles
  - [ ] Success animation on goal reached
- [ ] Add audio
  - [ ] Loop background (fast-paced)
  - [ ] Collision SFX
  - [ ] Goal reached SFX
- [ ] Test & balance
  - [ ] Adjust obstacle speed
  - [ ] Verify difficulty tuning
  - [ ] Check fairness (no impossible gaps)
  - [ ] Playtest with different boy types
- [ ] Register with encounter system

**Success Criteria:**
- Minigame feels distinct from rhythm game
- Difficulty appropriately challenging
- No player frustration from unfair obstacles

---

#### [TODO] Implement Third Minigame - Social Choice
**Priority:** 🟠 HIGH
**Size:** M
**Owner:** TBD
**Depends on:** First minigame completion
**Blocks:** Social interaction content

**Tasks:**
- [ ] Design social choice concept
  - [ ] Define 3-4 dialogue options
  - [ ] Identify correct option (1 path)
  - [ ] Write charming/funny dialogue
- [ ] Implement mg_social_choice object
  - [ ] Render dialogue options on screen
  - [ ] Track selection (mouse click or keyboard)
  - [ ] Highlight option on hover
  - [ ] Detect win/lose on selection
- [ ] Add visual polish
  - [ ] Character expression on selection
  - [ ] Animation/reaction for correct answer
  - [ ] Animation/reaction for incorrect answer
- [ ] Add audio
  - [ ] Option select sound
  - [ ] Character laugh/positive SFX
  - [ ] Character disappointed SFX
- [ ] Test & balance
  - [ ] Verify correct answer is fair
  - [ ] Check that joke/charm lands
  - [ ] Playtest with non-expert players
- [ ] Register with encounter system

**Success Criteria:**
- Text is readable and charming
- Correct answer feels like a reasonable choice (not unfair)
- Game variety increases with this addition

---

### Blocked

*(None currently)*

---

## 🔄 Secondary Priority Queue

### Code Quality & Refactoring

#### [TODO] Clean Up Debug Code
**Priority:** 🟢 LOW
**Size:** S
**Owner:** TBD
**Depends on:** None
**Blocks:** None (polish only)

**Tasks:**
- [ ] Remove `log("joined")` from oSchoolGirl.Step_0.gml
- [ ] Review for other debug statements
- [ ] Consider debug overlay for development (separate file)

**Success Criteria:**
- No debug logging in production code
- Release build is clean

---

#### [TODO] Extract Hardcoded Values to Constants
**Priority:** 🟡 MEDIUM
**Size:** S
**Owner:** TBD
**Depends on:** None
**Blocks:** Difficulty tuning efficiency

**Tasks:**
- [ ] Find all hardcoded numbers in oSchoolBoy
  - [ ] movement_pause_timer = 50 → MOVEMENT_PAUSE_TIME
  - [ ] join_delay default → JOIN_DELAY_DEFAULT
  - [ ] love_progress increment → LOVE_PROGRESS_PER_STEP
- [ ] Add to constants.gml
- [ ] Replace all hardcoded instances
- [ ] Test that game still plays identically

**Success Criteria:**
- All "magic numbers" moved to constants
- Game behavior unchanged

---

### Feature Development (MVP Phase)

#### [TODO] Implement Girl Behavior Variety
**Priority:** 🟠 HIGH
**Size:** L
**Owner:** TBD
**Depends on:** Alert system stable (✅ done)
**Blocks:** Content richness

**Tasks:**
- [ ] Define girl personality types
  - [ ] Aggressive (fast join, bold)
  - [ ] Cautious (slow join, defensive)
  - [ ] Playful (medium join, flirty)
- [ ] Implement personality system
  - [ ] Add personality enum/constant
  - [ ] Modify alert timings based on personality
  - [ ] Modify spawn behavior based on personality
- [ ] Create visual differentiation
  - [ ] Design distinct sprite per personality type
  - [ ] Ensure personality is apparent from appearance
- [ ] Tune balance
  - [ ] Test all personality combinations
  - [ ] Ensure no personality is overpowered
  - [ ] Verify difficulty progression feels natural
- [ ] Register personalities in spawner

**Success Criteria:**
- Each personality type feels distinct
- No personality dominates the game
- Player can learn to anticipate behavior

---

#### [TODO] Implement Floor Difficulty Progression
**Priority:** 🟠 HIGH
**Size:** M
**Owner:** TBD
**Depends on:** Encounter system + minigame variety
**Blocks:** Progression feel

**Tasks:**
- [ ] Define floor progression structure
  - [ ] Floor 1 config (spawn rates, minigame difficulty, etc.)
  - [ ] Floor 2 config (increased challenge)
  - [ ] Floor 3 config (hard mode)
- [ ] Implement floor data system
  - [ ] Create scr_floor_config_get(floor_number)
  - [ ] Define difficulty curve
  - [ ] Define minigame selection pool per floor
- [ ] Integrate into game logic
  - [ ] Spawn rate varies by floor
  - [ ] Girl count increases by floor
  - [ ] Minigame difficulty increases by floor
- [ ] Create room progression
  - [ ] Create rm_school_floor2
  - [ ] Create rm_school_floor3 (optional for MVP)
  - [ ] Implement floor transitions
- [ ] Test progression
  - [ ] Playtest each floor
  - [ ] Verify difficulty curve feels natural
  - [ ] Check that progression rewards improvement

**Success Criteria:**
- Each floor feels noticeably more challenging
- Player has clear sense of progression
- Difficulty spike not too steep at any point

---

#### [TODO] Implement Score & Win Condition
**Priority:** 🔴 CRITICAL
**Size:** M
**Owner:** TBD
**Depends on:** Encounter system returning results
**Blocks:** Game closure

**Tasks:**
- [ ] Define scoring system
  - [ ] Points for successful capture
  - [ ] Bonus points for difficulty
  - [ ] Bonus points for speed
- [ ] Implement score tracking
  - [ ] Add score variable to oGame
  - [ ] Update score on capture success
  - [ ] Display score on-screen
- [ ] Define win conditions
  - [ ] Capture X boys per floor to advance
  - [ ] Time limit per floor (optional)
  - [ ] No teacher catching (lose condition)
- [ ] Implement win/lose screens
  - [ ] Create win state display
  - [ ] Create lose state display
  - [ ] Allow retry or move to next floor
- [ ] Test game closure
  - [ ] Can win a floor
  - [ ] Can lose a floor
  - [ ] Progression to next floor works

**Success Criteria:**
- Player has clear objective (capture X boys)
- Game can be won/lost definitively
- Score feels rewarding

---

### Audio & Music

#### [TODO] Implement Audio System
**Priority:** 🟠 HIGH
**Size:** L
**Owner:** TBD
**Depends on:** None
**Blocks:** Game feel, polish

**Tasks:**
- [ ] Create audio management object (oAudioManager)
  - [ ] Background music player
  - [ ] SFX player (support multiple simultaneous)
  - [ ] Volume controls
- [ ] Source audio files
  - [ ] Find/create floor music (upbeat, 120-130 BPM)
  - [ ] Create minigame SFX (select, error, success)
  - [ ] Create game SFX (capture, alert, join)
- [ ] Implement audio calls
  - [ ] Play music on room start
  - [ ] Play SFX on key events
  - [ ] Loop music correctly
- [ ] Test audio
  - [ ] Volume levels appropriate
  - [ ] No overlap/distortion
  - [ ] Loops seamless

**Success Criteria:**
- Music enhances game feel
- SFX provides clear feedback
- No audio clipping or overlap

---

### Visual Polish

#### [TODO] Add Particle Effects
**Priority:** 🟡 MEDIUM
**Size:** L
**Owner:** TBD
**Depends on:** Encounter system stable
**Blocks:** Game juice

**Tasks:**
- [ ] Create particle system
  - [ ] Particles on beam impact
  - [ ] Particles on capture
  - [ ] Particles on minigame success
- [ ] Design particle visual
  - [ ] Heart particles (love theme)
  - [ ] Sparkle particles (impact)
  - [ ] Confetti particles (success)
- [ ] Implement particle spawning
  - [ ] Integrate with capture event
  - [ ] Integrate with encounter success
  - [ ] Test visual density
- [ ] Polish particle appearance
  - [ ] Adjust color, speed, lifetime
  - [ ] Ensure doesn't obscure gameplay
  - [ ] Performance check (no slowdown)

**Success Criteria:**
- Particles enhance feel without distraction
- No performance degradation
- Visuals feel more "juicy"

---

#### [TODO] Add Screen Effects (Shake, Fade)
**Priority:** 🟡 MEDIUM
**Size:** M
**Owner:** TBD
**Depends on:** Camera system stable (✅ done)
**Blocks:** Game feel enhancement

**Tasks:**
- [ ] Implement camera shake
  - [ ] Add shake on beam impact
  - [ ] Add shake on capture
  - [ ] Intensity tweaking
- [ ] Implement color fade effects
  - [ ] Fade to white on capture
  - [ ] Fade to black on transition
  - [ ] Fade timing
- [ ] Integrate with events
  - [ ] Trigger shake from oGame
  - [ ] Trigger fades from transitions
  - [ ] Cancel conflicting effects
- [ ] Test
  - [ ] Effects don't break gameplay
  - [ ] Timing feels natural
  - [ ] No motion sickness on repeated play

**Success Criteria:**
- Screen effects enhance impact moments
- Effects feel natural, not overdone
- No accessibility issues

---

## 📊 Backlog - Future Scope

### Advanced Features (Post-MVP)

- [ ] Boss encounters (popular girls)
- [ ] Unlock system (player skins, minigames)
- [ ] Leaderboard / daily challenge
- [ ] Replay recording
- [ ] Controller support (gamepad)
- [ ] Custom difficulty settings
- [ ] Tutorial / help system
- [ ] Settings menu (volume, accessibility)
- [ ] Achievement system

### Content Expansion (Post-MVP)

- [ ] 10+ additional minigames
- [ ] 5+ additional school locations
- [ ] Story/progression narrative
- [ ] Character profiles / relationship tracking
- [ ] Cosmetic unlocks
- [ ] Easter eggs

### Technical Debt (Refactoring)

- [ ] Asset organization (sprite sheet consolidation)
- [ ] Code documentation (API reference)
- [ ] Performance profiling (if needed)
- [ ] Build optimization
- [ ] Save/load system completion

---

## 🎯 Estimated Team Capacity

### Current Setup
- **Primary Developer:** 1
- **Capacity:** ~40 hours/week

### Time Estimates (for reference)
- **Week 1 Sprint:** Encounter dispatch + 1 minigame = 12-15 hours
- **Week 2 Sprint:** 2-3 minigames + difficulty system = 15-20 hours
- **Week 3 Sprint:** Polish, bug fixes, game closure = 10-15 hours

### Total Estimated for MVP
**~9 weeks of development** (solo developer, full-time)

---

## ✅ Definition of Done

A task is "DONE" when:

1. **Code written** — Feature implemented per design
2. **Code reviewed** — Checked against architecture standards
3. **Tested** — Works as intended, no obvious bugs
4. **Documented** — Added to appropriate doc file
5. **No regressions** — Existing features still work
6. **Performance** — No significant FPS drop
7. **Merged** — Committed to main branch

---

## 🔄 Weekly Planning Ritual

Every Monday (recommended):

1. Review completed tasks from previous week
2. Update task statuses
3. Identify blockers and dependencies
4. Assign 3-5 tasks for the week
5. Update task estimates if needed
6. Review project health (on track? delays?)

---

## 📞 Questions to Ask When Stuck

- Is there a design doc for this feature? → Check 01-05_*.md
- What's the architectural pattern for this? → Check 02_TECHNICAL_ARCHITECTURE.md
- How should this be implemented? → Check 03_GAMEPLAY_SYSTEMS.md or 04_ENCOUNTER_FRAMEWORK.md
- Are there content standards? → Check 05_CONTENT_RULES.md
- What's the current status? → Check 06_PROJECT_STATUS.md

