/// ============================================================
/// MINIGAME SYSTEM - IMPLEMENTATION GUIDE
/// ============================================================
///
/// This file documents the complete WarioWare-style minigame
/// encounter system architecture for your GameMaker project.
///
/// System initialized automatically in oGame Create_0.gml
/// via initGlobalEncounters() call.
///
/// ============================================================
/// 1. TRIGGERING A MINIGAME (From Overworld Code)
/// ============================================================
///
/// Simplest approach — call from any room/object:
///
///     triggerEncounter("baseball");
///
/// To pass context to the minigame, set encounter_context on
/// oEncounterController BEFORE calling startEncounter().
/// scr_capture_manager_trigger_encounter does this automatically
/// (difficulty, boy_guid, boy_sprite). Custom triggers should do:
///
///     oEncounterController.encounter_context = {
///         difficulty: 2,
///         boy_guid:   _boy.guid,
///         boy_sprite: _boy.sprite_index
///     };
///     oEncounterController.startEncounter("baseball");
///
/// ============================================================
/// 2. CREATING A NEW MINIGAME
/// ============================================================
///
/// Step 1: Create object (e.g., oMG_PuzzleGame)
///
/// Step 2: Implement Create Event with CONTRACT:
///
///     enum MG_PuzzleState {
///         WAIT,
///         ACTIVE,
///         RESOLVE
///     }
///
///     state        = MG_PuzzleState.WAIT;
///     result       = undefined;
///     encounter_ref = undefined;
///     context      = {};          // populated by oMinigameHost
///     resolve_timer = 0;
///
///     // Minigame-specific variables
///     timer = 0;
///     score = 0;
///
///     // REQUIRED callback function
///     function endGame(_success) {
///         if (is_undefined(encounter_ref)) return;
///         result = { success: _success, score: score };
///         result_text = _success ? "SUCCESS!" : "MISS!";
///         state = MG_PuzzleState.RESOLVE;
///         resolve_timer = 0;
///     }
///
/// Step 3: Implement Step Event
///     - Handle input
///     - Update game state
///     - Call endGame(true/false) when done
///     - Handle RESOLVE state with frame-counted return:
///
///     // At the top of Step, before other states:
///     if (state == MG_PuzzleState.RESOLVE) {
///         resolve_timer++;
///         if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
///             encounter_ref.returnFromMinigame(result);
///             instance_destroy();
///         }
///         exit;
///     }
///
/// Step 4: Implement Draw Event (Draw_64 for GUI)
///     - Draw minigame UI
///     - Use room_width/room_height (640x360 in rm_minigame)
///     - Wrap pure debug text in if (global.debug_mode)
///     - TIME display and result text are always drawn (gameplay UI)
///
/// Step 5: Register in encounter_registry:
///
///     global.encounter_registry.puzzle_game = {
///         obj: oMG_PuzzleGame,
///         duration: 300,  // Frames @ 60fps — used by watchdog
///         difficulty: 2,  // 1-3 scale (default; caller can override via context)
///         tags: ["puzzle", "timed"],
///         name: "Puzzle Master"
///     };
///
/// ============================================================
/// 3. MINIGAME CONTRACT (REQUIRED)
/// ============================================================
///
/// Every minigame MUST have these variables:
///
/// - state        : Enum-based state machine (must include RESOLVE)
/// - result       : Struct with game result data
/// - encounter_ref: Reference to EncounterController (set by host)
/// - context      : Read-only struct from overworld (set by host)
/// - resolve_timer: Frame counter for result display phase
///
/// Context fields (read these, never write them):
/// - context.difficulty  : 1-3 difficulty from registry (or caller override)
/// - context.boy_guid    : guid of the captured boy
/// - context.boy_sprite  : sprite_index of the captured boy
///
/// Function:
/// - endGame(_success) : Call when minigame outcome is decided.
///   Sets state = RESOLVE, fills result, resets resolve_timer.
///   Does NOT call returnFromMinigame — that happens in Step RESOLVE.
///
/// Rules Minigames MUST follow:
/// ✗ Do NOT change rooms
/// ✗ Do NOT access/modify global overworld state directly
/// ✗ Do NOT create persistent instances
/// ✗ Do NOT call returnFromMinigame except from Step RESOLVE handler
/// ✗ Do NOT use call_later for the return — use the resolve_timer pattern
///
/// What Minigames CAN do:
/// ✓ Use state machines for gameplay
/// ✓ Create temporary instances (destroyed when minigame ends)
/// ✓ Read context fields (difficulty, boy_guid, boy_sprite)
/// ✓ Use timers, animations, any GameMaker features
///
/// ============================================================
/// 4. READING MINIGAME RESULTS (In Overworld)
/// ============================================================
///
/// After minigame completes and world is restored:
///
///     var result = oEncounterController.last_result;
///
///     if (result.success) {
///         // Victory - award points, items, etc
///         player_score += 100;
///     } else {
///         // Loss - play fail animation, etc
///         show_message("Failed!");
///     }
///
/// Result structure customizable per minigame:
///
///     result = {
///         success: true,
///         score: 500,
///         time_taken: 120,
///         perfect: true
///     };
///
/// ============================================================
/// 5. ENCOUNTER REGISTRY STRUCTURE
/// ============================================================
///
/// Location: scripts/encounter_registry/encounter_registry.gml
///
/// Add new minigames as struct members:
///
///     global.encounter_registry = {
///         baseball: {
///             obj: oMG_Baseball,
///             duration: 300,      // load-bearing: watchdog = duration * 2
///             difficulty: 1,
///             tags: ["reaction", "timing"],
///             name: "Catch!"
///         },
///         puzzle_game: {
///             obj: oMG_PuzzleGame,
///             duration: 600,
///             difficulty: 2,
///             tags: ["puzzle", "logic"],
///             name: "Solve It!"
///         }
///     };
///
/// NOTE: duration is load-bearing. The watchdog timer on
/// oEncounterController fires at duration * 2, forcing a failure
/// result if the minigame hangs. Set it accurately.
///
/// ============================================================
/// 6. ENCOUNTER CONTROLLER API
/// ============================================================
///
/// oEncounterController.startEncounter(_id)
///     - Begin minigame by registry ID
///     - Returns: true if successful
///
/// oEncounterController.returnFromMinigame(_result)
///     - Called BY the minigame's Step RESOLVE handler
///     - Handles world restoration and transition back
///     - DO NOT call manually from outside minigame Step
///
/// oEncounterController.state  (EncounterState enum)
///     - IDLE          : No active encounter
///     - TRANSITIONING : Going to or from minigame room
///     - IN_MINIGAME   : Minigame is running (watchdog active)
///
/// oEncounterController.encounter_context
///     - Struct set by caller before startEncounter
///     - Passed to active minigame as context (read-only)
///     - Cleared to {} when encounter ends
///
/// oEncounterController.last_result
///     - Struct: result of last completed minigame
///
/// ============================================================
/// 7. WORLD STATE SYSTEM
/// ============================================================
///
/// Automatically saves/restores all oSerializable objects:
///
/// Before minigame:
/// - All oSerializable objects serialized
/// - Position, state data captured
///
/// After minigame:
/// - Serialized objects destroyed
/// - New instances created from snapshots
/// - All object state restored
///
/// To make an object serializable:
/// 1. Parent it to oSerializable (or inherit pattern)
/// 2. Implement: serialize() returns data struct
/// 3. Implement: deserialize(data) restores state
///
/// ============================================================
/// 8. EXAMPLE: COMPLETE MINIMAL MINIGAME
/// ============================================================
///
/// Object: oMG_Clicker
/// Purpose: Click target N times in time limit
///
/// --- Create Event ---
/// enum MG_ClickerState { WAIT, PLAYING, RESOLVE }
///
/// state         = MG_ClickerState.WAIT;
/// result        = undefined;
/// encounter_ref = undefined;
/// context       = {};
/// resolve_timer = 0;
///
/// clicks       = 0;
/// target_clicks = 10;
/// time_limit    = 180;  // 3 seconds
/// elapsed_time  = 0;
/// result_text   = "";
///
/// function endGame(_success) {
///     if (is_undefined(encounter_ref)) return;
///     result      = { success: _success, clicks: clicks };
///     result_text = _success ? "SUCCESS!" : "MISS!";
///     state       = MG_ClickerState.RESOLVE;
///     resolve_timer = 0;
/// }
///
/// --- Step Event ---
/// elapsed_time++;
///
/// if (state == MG_ClickerState.RESOLVE) {
///     resolve_timer++;
///     if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
///         encounter_ref.returnFromMinigame(result);
///         instance_destroy();
///     }
///     exit;
/// }
///
/// if (state == MG_ClickerState.WAIT) {
///     state = MG_ClickerState.PLAYING;
/// }
///
/// if (state == MG_ClickerState.PLAYING) {
///     if (elapsed_time > time_limit) endGame(false);
///     if (mouse_check_button_pressed(mb_left)) {
///         clicks++;
///         if (clicks >= target_clicks) endGame(true);
///     }
/// }
///
/// --- Draw_64 Event ---
/// draw_set_halign(fa_center);
/// draw_text(320, 180, "Clicks: " + string(clicks) + "/" +
///     string(target_clicks));
/// draw_text(320, 200, "Time: " +
///     string((time_limit - elapsed_time) div 60));
///
/// if (state == MG_ClickerState.RESOLVE) {
///     draw_set_color(c_yellow);
///     draw_text(320, 140, result_text);
///     draw_text(320, 160, "(Returning in 5 seconds)");
///     draw_set_color(c_white);
/// }
///
/// if (global.debug_mode) {
///     draw_set_halign(fa_left);
///     draw_set_color(c_gray);
///     draw_text(10, 10, "STATE: " + string(state));
///     draw_text(10, 25, "CLICKS: " + string(clicks));
///     draw_set_color(c_white);
/// }
/// draw_set_halign(fa_left);
///
/// --- Register in encounter_registry ---
/// global.encounter_registry.clicker = {
///     obj: oMG_Clicker,
///     duration: 180,
///     difficulty: 1,
///     tags: ["reaction", "clicking"],
///     name: "Click Master"
/// };
///
/// --- Trigger from overworld ---
/// oEncounterController.encounter_context = {
///     difficulty: 1,
///     boy_guid:   _boy.guid,
///     boy_sprite: _boy.sprite_index
/// };
/// oEncounterController.startEncounter("clicker");
///
/// ============================================================
