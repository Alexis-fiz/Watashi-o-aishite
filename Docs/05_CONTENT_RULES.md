# 05_CONTENT_RULES.md
## Content Creation & Consistency Standards

Guidelines for maintaining coherence, quality, and design integrity across **LOVE BEAM: PETAL PANIC**.

---

## 🎨 Visual Style Standards

### Character Design

#### Player Character
- **Age:** High school (16-18)
- **Gender:** Flexible (design allows multiple player skins)
- **Style:** Anime-inspired, expressive
- **Personality:** Shown through: idle animation, reactions, beam effects
- **Silhouette:** Distinctive, readable at small scales

#### School Boys (Targets)
- **Count:** 6-8 distinct designs
- **Variety:**
  - Athletic boy (sports club)
  - Nerdy boy (glasses, books)
  - Popular boy (confident, fashionable)
  - Quiet boy (shy, studious)
  - Rebel boy (punk style)
  - Foreign boy (exotic look)
  - etc.
- **Personality tells:** Pose, clothing, props
- **Animation:** Idle loop, startled (on beam), captured (sprite change)

#### Rival Girls
- **Count:** 4-6 distinct designs
- **Personality types:**
  - Aggressive (assertive, bold)
  - Cautious (hesitant, defensive)
  - Playful (flirty, teasing)
  - Serious (competitive, focused)
- **Animation:** Idle loop, alert (different pose), joined (facing target)
- **Visual feedback:** Color glow when alerted

#### Teachers (Hazards)
- **Designs:** 2-3 distinct teachers
- **Behavior:** Patrol hallways, appear and disappear
- **Visual:** Authority-bearing (sharp clothing, stern face)

### Color Palette
```
Primary (Love/Affection): Pink, Red, Magenta
Secondary (Energy): Yellow, Purple
Neutral (UI): White, Gray, Black
Accent (Highlights): Light cyan, Lime green
Danger (Teachers): Dark red, Orange
```

### Animation Standards

#### Idle Loop
- **Length:** 4-8 frames
- **Speed:** 1-2 frames per step
- **Breathing:** Subtle movement
- **Eye contact:** Vary gaze direction for personality

#### Alerted Animation
- **Transition:** Snap to alert pose (instant or 2-frame)
- **Pose:** Face toward target, lean forward (tension)
- **Duration:** Loop while alerted

#### Joined Animation
- **Transition:** Smooth shift to "joined" pose
- **Pose:** Stance widened, confident
- **Duration:** Loop until scene change

#### Captured/Hit Animation
- **Trigger:** Love beam connects or capture starts
- **Frames:** 4-6 frame impact
- **Expression:** Surprised, flustered, cute
- **Recovery:** Natural idle or fade to minigame

---

## 🎯 Gameplay Balance Standards

### Boy Capture Difficulty

#### Tier 1 (Easy Boys)
- **Join Delay:** 60 steps (1 second)
- **Love Required:** 150 progress
- **Minigame Difficulty:** Easy (1-2)
- **Rarity:** Common
- **Spawn Rate:** 2 per minute in floor 1

#### Tier 2 (Medium Boys)
- **Join Delay:** 50 steps (0.83 seconds)
- **Love Required:** 180 progress
- **Minigame Difficulty:** Medium (2-3)
- **Rarity:** Uncommon
- **Spawn Rate:** 1 per minute in floor 1

#### Tier 3 (Hard Boys)
- **Join Delay:** 40 steps (0.67 seconds)
- **Love Required:** 210 progress
- **Minigame Difficulty:** Hard (3-4)
- **Rarity:** Rare
- **Spawn Rate:** 1 per 3 minutes in floor 1

### Rival Girl Balance

#### Standard Girl
- **Alert Response:** 60 steps
- **Join Speed:** Average
- **Behavior:** Predictable
- **Competitiveness:** Medium
- **Frequency:** 60% of spawns

#### Aggressive Girl
- **Alert Response:** 40 steps
- **Join Speed:** Fast
- **Behavior:** Proactive
- **Competitiveness:** High
- **Frequency:** 25% of spawns
- **When:** Floor 2+

#### Defensive Girl
- **Alert Response:** 80 steps
- **Join Speed:** Slow
- **Behavior:** Reactive
- **Competitiveness:** Low
- **Frequency:** 15% of spawns
- **When:** Floor 2+

### Minigame Difficulty Curve

#### By Floor & Category

| Category | Floor 1 | Floor 2 | Floor 3+ |
|----------|---------|---------|----------|
| Rhythm | Easy | Medium | Hard |
| Tracing | Easy | Medium | Hard |
| Logic | Easy | Medium | Hard |
| Evasion | Medium | Hard | Chaos |
| Speed | Medium | Hard | Insane |
| Social | Easy | Easy | Medium |

---

## 🎮 Minigame Content Rules

### Minigame Duration
- **Minimum:** 2 seconds (120 frames @ 60 FPS)
- **Target:** 3-5 seconds (180-300 frames)
- **Maximum:** 6 seconds (360 frames)

**Rationale:** Fast pacing, fits arcade feel

### Minigame Win Rates (Target)
- **Easy:** 85-90% win rate for skilled players
- **Medium:** 60-70% win rate for skilled players
- **Hard:** 40-50% win rate for skilled players

### Minigame Clarity
- **Input required** must be obvious within 1 second
- **Win condition** must be learnable on first try
- **Lose condition** must be clear (not random)
- **Visual feedback** on every input

### Minigame Fairness
- No RNG that determines win (input-based always)
- No hidden mechanics
- Player skill should determine outcome
- No time-pressure that's unreasonable

### Minigame Personality
- Each minigame should have distinct character
- Different boys should trigger different games
- Humor/charm in animations and text
- Respect for player (not condescending)

---

## 🏫 School Location Standards

### Location Types

#### Classroom
- **Features:** Desks, chalkboard, windows
- **Encounters:** Note passing, eye contact, rhythm
- **Hazard:** Teacher patrols

#### Hallway
- **Features:** Lockers, bulletin boards, overhead lights
- **Encounters:** Locker codes, evasion, texting
- **Hazard:** Teacher appears randomly

#### Cafeteria
- **Features:** Tables, food trays, vending machines
- **Encounters:** Tray balancing, social interaction
- **Hazard:** Food mishaps, crowd chaos

#### Gymnasium
- **Features:** Court, bleachers, equipment
- **Encounters:** Dodgeball, eye contact, athletic challenges
- **Hazard:** Active sports, collisions

#### Rooftop
- **Features:** Open space, fence, sky
- **Encounters:** Confession moments, quiet encounters
- **Hazard:** Wind, exposure (low hazard)

#### Library
- **Features:** Books, reading areas, quiet zones
- **Encounters:** Whispered communication, logic puzzles
- **Hazard:** Librarian (very strict)

### Visual Consistency
- **Color scheme:** School-appropriate (blues, greens, neutrals)
- **Clutter:** Readable despite decoration
- **Lighting:** Bright, indoor
- **Depth:** Layers create depth without confusion

---

## 🎵 Audio Standards

### Music
- **Style:** Upbeat, energetic, arcade-inspired
- **Tempo:** 120-140 BPM
- **Instrumentation:** Electronic + acoustic blend
- **Length:** 1-2 minute loops per floor

### Sound Effects

#### UI Sounds
- **Select:** Soft beep (confirmation)
- **Error:** Buzzer (failure)
- **Level up:** Chime sequence (progression)

#### Gameplay Sounds
- **Beam fire:** Whoosh + charge tone
- **Beam hit:** Sparkle + impact
- **Alert:** Ping (gentle warning)
- **Capture:** Triumphant stab

#### Minigame Sounds
- **Correct input:** Ding or satisfying hit
- **Wrong input:** Buzzer or error tone
- **Win:** Fanfare or celebration
- **Lose:** Sad trombone or deflation

### Volume Levels
- **Music:** -6dB (doesn't overpower SFX)
- **SFX:** 0dB (clear and present)
- **UI:** -12dB (subtle)
- **Voices:** -3dB (important, clear)

---

## 📝 Text & Dialogue Standards

### Player Agency
- **Tone:** Respectful, not condescending
- **Humor:** Self-aware, not mocking
- **Inclusivity:** Gender-neutral defaults, options for preferences
- **Length:** 1-3 words per prompt (quick reading)

### Boy Names & Personalities
- **Variety:** Different names, backgrounds, interests
- **Respect:** Characters feel like individuals, not stereotypes
- **Charm:** Personality visible in minigame dialogue
- **Memorability:** Names short, pronounceable, distinctive

### Girl Names & Personalities
- **Competitive without mean** — Rivals, not villains
- **Distinct personality types** — Not all same archetype
- **Respect:** Capable competitors, worthy challenges
- **Relationship:** Tension, not hatred (later: potential friendship?)

### Example Dialogue

#### Boy Introduction
```
"Hey, nice to see you..."
"Oh, it's you!"
"Wait, do I know you?"
```

#### Alert Girl Reaction
```
"Oh no you don't!"
"He's mine!"
"Back off!"
```

#### Minigame Prompt
```
"DANCE BATTLE"
"Follow the steps!"
```

#### Win Screen
```
"You win!"
"He's yours!"
"Lucky..."
```

#### Lose Screen
```
"Better luck next time"
"Try again?"
"She was faster..."
```

---

## 🎯 Content Pipeline Workflow

### Creating a New Boy
1. **Design:** Sketch concept, decide personality tier
2. **Sprites:** Create idle, alert, hit animations
3. **Define:** Set capture difficulty (tier 1-3)
4. **Assign:** Link to minigame category preference
5. **Balance:** Playtest, adjust if needed
6. **Document:** Add to boy roster

### Creating a New Girl
1. **Design:** Sketch concept, decide personality type
2. **Sprites:** Create idle, alert, joined animations
3. **Define:** Set alert response time, competitiveness
4. **Behavior:** Wander radius, movement speed
5. **Balance:** Playtest vs. different boys
6. **Document:** Add to girl roster

### Creating a New Minigame
1. **Concept:** Pick category, difficulty level
2. **Prototype:** Create basic object with win/lose
3. **Polish:** Add feedback, sound, animation
4. **Balance:** Adjust difficulty, time limits
5. **Test:** Verify with multiple target boys
6. **Register:** Add to minigame registry
7. **Document:** Add to encounter framework

### Creating a New Location
1. **Design:** Sketch layout, identify hazards
2. **Sprite:** Create room background
3. **Objects:** Place boys, girls, hazards
4. **Test:** Play through, verify readability
5. **Polish:** Add decorative objects, refine lighting
6. **Document:** Add to location guide

---

## ✅ Content Checklist

### Before Deploying Any New Content

- [ ] Visually consistent with existing assets
- [ ] Gameplay balanced (difficulty, timing)
- [ ] Audio consistent with game's sonic palette
- [ ] Text is concise and respectful
- [ ] Performance acceptable (frame rate stable)
- [ ] No clipping or visual artifacts
- [ ] Tested on at least 2 scenarios
- [ ] Documented in appropriate file
- [ ] Code follows architectural patterns
- [ ] No hardcoded values (use constants)

---

## 📊 Content Iteration Feedback

### Playtest Metrics to Track

| Metric | Target | Action if Low | Action if High |
|--------|--------|---------------|----------------|
| Win Rate | 60-75% | Reduce difficulty | Increase difficulty |
| Attempts per capture | 1-2 | Reduce friction | Increase challenge |
| Time on floor | 2-3 min | Increase enemy count | Decrease pacing |
| Player frustration | Low | Check fairness | Verify clarity |
| Replay interest | High | Increase variety | Balance difficulty |

### Feedback Integration Cycle
1. **Playtest** → Gather metrics and feedback
2. **Analyze** → Identify problem areas
3. **Iterate** → Adjust difficulty, clarity, timing
4. **Retest** → Verify improvements
5. **Document** → Update content rules if pattern emerges

