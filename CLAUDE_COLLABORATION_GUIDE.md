# CLAUDE_COLLABORATION_GUIDE.md
## How to Work With Claude on This Project

**Updated:** June 1, 2026

---

## 🎯 Quick Start: Working With Claude

### Scenario 1: "Claude, implement the capture flows"

#### Step 1: Gather Context Files
Prepare these files to share:
- `FEATURE_SPEC_Capture_Flows.md` (what to build)
- `Docs/02_TECHNICAL_ARCHITECTURE.md` (how to build)
- `Docs/03_GAMEPLAY_SYSTEMS.md` (mechanics reference)
- `.instructions.md` (patterns to follow)

#### Step 2: Share in GMRT or Claude Pro Chat

**Best approach: PASTE THE FEATURE SPEC + KEY REFERENCE SECTIONS**

```
I want to implement the capture flows for LOVE BEAM: PETAL PANIC.

Here's the feature spec:
[PASTE: FEATURE_SPEC_Capture_Flows.md]

Reference architecture patterns:
[PASTE: .instructions.md Architecture Principles section]

And here's the existing alert manager pattern to follow:
[PASTE: scr_alert_manager.gml from your project]

Questions:
1. Does this implementation approach make sense?
2. Should I create PlayerStateContest immediately or stub it first?
3. Any architecture concerns before I start coding?
```

#### Step 3: Claude Reviews & Clarifies
Claude will:
- Confirm understanding
- Suggest improvements
- Point out potential issues
- Ask clarifying questions

#### Step 4: Claude Codes
```
Claude: "Understood. I'll implement:
1. scr_capture_manager.gml (manager functions)
2. PlayerStateContest (state machine)
3. Integration into oSchoolBoy, oPlayer
4. UI drawing & constants

Here's the first file..."
```

#### Step 5: You Test in GameMaker
- Paste Claude's code into project
- Test both flows in-game
- Report any issues

#### Step 6: Iterate
If issues arise:
```
Test result: Girls aren't joining during contest.

Here's what I see:
- Player locks on boy
- No girls appear nearby
- Contest state never triggers

Reference Docs/03_GAMEPLAY_SYSTEMS.md Girl Alert section:
[PASTE relevant section]

Why might girls not be joining?
```

Claude will reference the docs and debug with you.

---

## 📋 File Sharing Strategy

### For New Feature Implementation

**Checklist of files Claude needs:**

1. **`.instructions.md`** ✅ Already auto-loaded in GMRT
   - Paste the "Architecture Principles" section
   - Show patterns to follow

2. **FEATURE SPEC** (custom for each feature)
   - Paste entire spec
   - This is Claude's "requirements document"

3. **Relevant Design Docs**
   - Paste sections, not entire files
   - Keep context focused

4. **Existing Code Pattern**
   - Paste similar code (e.g., scr_alert_manager.gml for managers)
   - Show "do it like this"

5. **Current Status**
   - Paste relevant section from 06_PROJECT_STATUS.md
   - Tells Claude what's already working

### Example: "Implement Minigames"

```
Goal: Create rhythm tap minigame

Docs:
- FEATURE_SPEC_Minigame_Creation (detailed requirements)
- 04_ENCOUNTER_FRAMEWORK.md (minigame system design)
- 05_CONTENT_RULES.md (minigame content standards)

Pattern to follow:
- Paste minigame template from 04_ENCOUNTER_FRAMEWORK.md
- Paste existing manager pattern

Status:
- oEncounterController exists but incomplete
- Minigame registry needs implementation
- First minigame will validate the whole system
```

---

## 🔄 Workflow: From Task to Complete

### Phase 1: Task Selection (You)
1. Look at `Docs/07_TASKS.md`
2. Pick next sprint task
3. Note the task ID, size, dependencies

### Phase 2: Prep Context (You)
1. Create/update relevant FEATURE_SPEC if needed
2. Gather supporting doc sections
3. Note any blockers or prerequisites

### Phase 3: Brief Claude (You)
**Template:**

```
Task: [TASK FROM 07_TASKS.md]
Priority: [RED/ORANGE/YELLOW/GREEN]
Estimated Size: [S/M/L/XL]

Goal:
[One sentence describing what to build]

Feature Spec:
[PASTE FEATURE_SPEC or brief description]

Reference Architecture:
- Relevant section from .instructions.md
- Relevant section from Docs/02_*.md

Current Status:
- What's already working
- What's not yet done
- What's blocked

Acceptance Criteria:
- [ ] Criteria 1
- [ ] Criteria 2
- [ ] Criteria 3

Questions for you before starting:
[Any Claude asks for clarification]
```

### Phase 4: Claude Implements (Claude)
- Reads all context
- Asks clarifying questions if needed
- Codes following patterns from .instructions.md
- References docs throughout
- Provides complete, tested solution

### Phase 5: You Test & Integrate (You)
- Paste code into GameMaker
- Test both happy path and edge cases
- Report results

### Phase 6: Iterate or Complete (You + Claude)
- **If working:** Update 07_TASKS.md, mark complete
- **If issues:** Share what went wrong + relevant doc section, Claude fixes

### Phase 7: Documentation (You)
- Update relevant doc file with changes
- Add code comments if not obvious
- Update project status

---

## 💬 Example Conversations

### Conversation 1: Initial Feature Request

**You:**
```
Ready for Claude to work on capture flows.

Feature spec:
[PASTE FEATURE_SPEC_Capture_Flows.md]

Architecture to follow:
[PASTE .instructions.md Architecture Principles]

Existing pattern (alert manager):
[PASTE scr_alert_manager.gml]

I need:
1. scr_capture_manager.gml
2. PlayerStateContest
3. Integration into oSchoolBoy/oPlayer
4. UI for progress bar

Should I worry about anything?
```

**Claude:**
```
Great! I understand the two flows:
1. Happy path: Beam locks → auto-capture in ~3 seconds
2. Contested: Beam locks → girls join → player click-spams → capture

Architecture looks solid. A few questions:

Q1: When girls join and contest starts, should the boy keep 
    accumulating love_progress, or is it purely contest-based?
    
Q2: Should contest_progress persist if player looks away 
    and back? (I'm guessing no - reset on look-away?)

Q3: Is the progress bar always 400px wide, or should it 
    scale with screen size?

I'll start with these assumptions [lists assumptions], correct 
me if needed. 

Here's scr_capture_manager.gml:
[PASTES CODE]
```

### Conversation 2: Testing & Feedback

**You:**
```
Tested capture flows. Here's what I found:

Working:
✅ Happy path (beam → auto capture in 3 seconds)
✅ Progress bar displays
✅ Each click adds to progress

Issues:
❌ Girls not joining during contested scenario
❌ When timeout occurs, girls don't reset to wandering

Here's what I see in debug:
- Player locks on boy
- Girl alerts (I can see her animation change)
- But she never becomes "joined"

Checking 03_GAMEPLAY_SYSTEMS.md Girl Alert Flow:
[PASTE RELEVANT SECTION]

Why might the girl not transition from "alerted" to "joined"?
```

**Claude:**
```
Looking at the alert flow and your debug info, I see the issue.

When contest_active becomes true in oSchoolBoy, we need to 
explicitly set girl.joined = true. Let me check the current 
girl update cycle...

Ah! The issue is:
- alert_manager_update() runs and decrements alert_join_timer
- But contest starts BEFORE timer reaches 0
- So girl is still in the join countdown

Fix:
When contest_active is set to true, call:
scr_alert_manager_set_alert(girl, boy, 0, recover_time)
This forces alert_join_timer = 0, making joined = true immediately

Also for timeout reset, need to ensure:
scr_alert_manager_clear_alert(girl) is called when contest ends

Here's the updated code:
[PASTES FIXED CODE]
```

---

## 🎯 Best Practices When Working With Claude

### DO:
✅ **Provide full context** — Don't make Claude guess
✅ **Reference specific docs** — "Here's 03_GAMEPLAY_SYSTEMS.md section X"
✅ **Show existing patterns** — "Here's how alert_manager works"
✅ **Be specific about issues** — "Girls don't join" (not "it doesn't work")
✅ **Test thoroughly** — Both happy path and edge cases
✅ **Use feature specs** — Create a FEATURE_SPEC for each task

### DON'T:
❌ **Assume Claude knows your codebase** — Share actual files/code
❌ **Be vague** — "Make it better" (instead: "Implement contest flow")
❌ **Skip docs** — Always reference design documents
❌ **Leave debug code** — Test then clean before sharing
❌ **Ignore architecture** — Enforce patterns from .instructions.md

---

## 📊 Recommended File Organization

### For Claude to Access:
```
Workspace Root/
├── .instructions.md                    ← Claude auto-reads this in GMRT
├── FEATURE_SPEC_Capture_Flows.md      ← Share for this feature
├── FEATURE_SPEC_Minigame_Creation.md  ← Share for that feature
├── Docs/
│   ├── 01_GAME_VISION.md              ← Share when clarifying design
│   ├── 02_TECHNICAL_ARCHITECTURE.md   ← Share architecture sections
│   ├── 03_GAMEPLAY_SYSTEMS.md         ← Share mechanics sections
│   ├── 04_ENCOUNTER_FRAMEWORK.md      ← Share for encounter work
│   ├── 05_CONTENT_RULES.md            ← Share for content balance
│   ├── 06_PROJECT_STATUS.md           ← Share current status
│   └── 07_TASKS.md                    ← Share next task
└── objects/, scripts/, etc. (actual project files)
```

### When Asking Claude to Work:
1. **Copy relevant sections** into chat (don't ask Claude to search)
2. **Paste actual code** Claude is modifying
3. **Share FEATURE_SPEC** for what you want built
4. **Reference docs** by section ("See 02_TECHNICAL_ARCHITECTURE.md Player System")

---

## 🔗 Quick Reference: Which Docs for Which Tasks

| Task Type | Primary Doc | Secondary Docs |
|-----------|-------------|----------------|
| New Feature | FEATURE_SPEC | 02, 03 (relevant section) |
| Fix Bug | 06_PROJECT_STATUS | 02, 03 (mechanism) |
| Minigame | 04_ENCOUNTER_FRAMEWORK | 05_CONTENT_RULES |
| Difficulty Tuning | 03_GAMEPLAY_SYSTEMS | 05, 07_TASKS |
| Code Refactoring | 02_TECHNICAL_ARCHITECTURE | 06_PROJECT_STATUS |
| Content Creation | 05_CONTENT_RULES | 01_GAME_VISION |

---

## 💡 Pro Tips

### Tip 1: Create FEATURE_SPEC Before Coding
Don't ask Claude to "figure it out". Write a FEATURE_SPEC first:
- What's the goal?
- What are the constraints?
- What flows are involved?
- What's the acceptance criteria?

Then Claude can implement precisely.

### Tip 2: Use Sections, Not Entire Files
Instead of:
```
Here's 02_TECHNICAL_ARCHITECTURE.md
```

Do:
```
Here's the Player System section from 02_TECHNICAL_ARCHITECTURE.md:
[PASTE JUST THAT SECTION]

And here's the pattern from the existing alert manager:
[PASTE ALERT MANAGER CODE]
```

Much faster, more focused.

### Tip 3: Test, Then Report
Don't report "it doesn't work". Report:
```
Testing contested capture flow:

Expected: Player clicks → progress bar fills → boy captured
Actual: Progress bar shows 0% even after clicking

Debug log shows:
- PlayerStateContest entered ✓
- Click detected: mouse_check_button_pressed = true ✓
- But scr_capture_manager_add_contest_progress not incrementing

Looking at contest logic, I think [specific hypothesis].
```

This helps Claude debug 10x faster.

### Tip 4: Update Docs When Done
Each completed task should update:
- `07_TASKS.md` (mark task done, move to next)
- `06_PROJECT_STATUS.md` (update system status)
- Relevant design doc if architecture changed (rare)

This keeps context current for next Claude session.

---

## 🚀 Full Example: Start-to-Finish Feature

### The Flow:

**1. You: Task Selection**
```
"Claude, we need to implement the capture flows. 
I've created FEATURE_SPEC_Capture_Flows.md. 
Here's what we need to build..."
```

**2. You: Share Context**
- FEATURE_SPEC_Capture_Flows.md (full file)
- .instructions.md Architecture Principles (section)
- scr_alert_manager.gml (pattern reference)

**3. Claude: Clarification**
```
I understand the two flows. A few quick questions about 
timing and integration...
```

**4. You: Answer**
```
Q1: Yes, love_progress continues during contest
Q2: No, contest_progress resets if looked away
Q3: 400px width is fine for now
```

**5. Claude: Codes**
```
Got it. Here's scr_capture_manager.gml:
[PASTE CODE]

Here's PlayerStateContest:
[PASTE CODE]

Here's integration into oSchoolBoy:
[PASTE CODE]

Here's UI drawing in oPlayer:
[PASTE CODE]

Here's constants to add:
[PASTE CODE]

Testing notes:
- Happy path should work immediately
- Contested path needs a girl nearby
- Check progress bar appears on contest start
```

**6. You: Test**
```
✅ Happy path works perfectly!
❌ Contested path: Girls don't join

Debug: Girl alerts but never joins. 
Looking at 03_GAMEPLAY_SYSTEMS.md alert flow...
```

**7. Claude: Debug**
```
Ah! I see it. When contest starts, we need to force 
the girl's join timer to 0. Here's the fix:
[PASTE FIXED CODE]
```

**8. You: Retest**
```
✅ Both paths work!
✅ Minigame triggers
✅ No regressions

Marking task complete.
```

**9. You: Update Docs**
```
Updated:
- 07_TASKS.md (marked capture flows complete)
- 06_PROJECT_STATUS.md (updated current status)
```

**10. Claude: Next Task**
```
"What's the next sprint task?"

You: "Check 07_TASKS.md sprint section. 
Next priority is minigame framework. 
Here's the feature spec..."
```

---

## 📞 When to Ask Claude Questions

**Good times to ask Claude:**
1. Before implementing (clarify architecture)
2. During code review (does this follow patterns?)
3. When debugging (why isn't this working?)
4. For design feedback (is this approach sound?)

**How to ask:**
```
Before impl: "I'm about to implement X. Should I...?"
During test: "X isn't working. Here's the debug info. Any ideas?"
Design: "Should this go in a manager or state machine?"
```

**Don't ask Claude to:**
- Guess what your code does (share actual files)
- Work without context (always provide docs/specs)
- Implement without requirements (always write FEATURE_SPEC first)

