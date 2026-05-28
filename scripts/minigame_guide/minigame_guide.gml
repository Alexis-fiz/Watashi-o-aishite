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
/// Simplest approach - call from any room/object:
///
///     triggerEncounter("baseball");
///
/// This automatically:
/// - Saves world state (all oSerializable objects)
/// - Transitions to rm_minigame
/// - Spawns minigame host
/// - Runs minigame
/// - Returns to previous room with restored state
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
///     state = MG_PuzzleState.WAIT;
///     result = undefined;
///     encounter_ref = undefined;
///     
///     // Minigame-specific variables
///     timer = 0;
///     score = 0;
///     
///     // REQUIRED callback function
///     function endGame(_success) {
///         state = MG_PuzzleState.RESOLVE;
///         result = { success: _success, score: score };
///         
///         call_later(0.1, time_source_units_seconds, function() {
///             if (is_undefined(encounter_ref)) return;
///             encounter_ref.returnFromMinigame(result);
///         });
///     }
///
/// Step 3: Implement Step Event
///     - Handle input
///     - Update game state
///     - Call endGame(true/false) when done
///
/// Step 4: Implement Draw Event (Draw_64 for GUI)
///     - Draw minigame UI
///     - Use room_width/room_height (640x360 in rm_minigame)
///
/// Step 5: Register in encounter_registry:
///
///     global.encounter_registry.puzzle_game = {
///         obj: oMG_PuzzleGame,
///         duration: 300,  // Frames @ 60fps
///         difficulty: 2,  // 1-3 scale
///         tags: ["puzzle", "timed"],
///         name: "Puzzle Master"  // Display name
///     };
///
/// ============================================================
/// 3. MINIGAME CONTRACT (REQUIRED)
/// ============================================================
///
/// Every minigame MUST have:
///
/// Variables:
/// - state        : Enum-based state machine
/// - result       : Object with game result data
/// - encounter_ref: Reference to EncounterController
///
/// Function:
/// - endGame(_success) : Call when minigame completes
///   - Takes: _success (bool) or (struct with success bool)
///   - Must call: encounter_ref.returnFromMinigame(result)
///   - Can delay via call_later() for final frame display
///
/// Rules Minigames MUST follow:
/// ✗ Do NOT change rooms
/// ✗ Do NOT access/modify global overworld state directly
/// ✗ Do NOT create persistent instances
/// ✗ Do NOT modify encounter_ref except for endGame callback
///
/// What Minigames CAN do:
/// ✓ Use state machines for gameplay
/// ✓ Create temporary instances (destroyed when minigame ends)
/// ✓ Read encounter_ref for metadata
/// ✓ Use timers, animations, any GameMaker features
///
/// ============================================================
/// 4. READING MINIGAME RESULTS (In Overworld)
/// ============================================================
///
/// After minigame completes and world is restored:
///
///     var result = getLastEncounterResult();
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
///         perfect: true,
///         custom_data: value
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
///             duration: 300,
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
/// ============================================================
/// 6. ENCOUNTER CONTROLLER API
/// ============================================================
///
/// Direct EncounterController functions (rarely needed):
///
/// oEncounterController.startEncounter(_id)
///     - Begin minigame by registry ID
///     - Returns: true if successful
///
/// oEncounterController.returnFromMinigame(_result)
///     - Called BY minigame when done
///     - Handles world restoration
///     - Transitions back to overworld
///     - DO NOT call manually
///
/// oEncounterController.state
///     - Current state (EncounterState enum)
///     - IDLE, TRANSITION_OUT, LOADING_MINIGAME, IN_MINIGAME, 
///       TRANSITION_IN, RESTORING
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
/// state = MG_ClickerState.WAIT;
/// result = undefined;
/// encounter_ref = undefined;
/// 
/// timer = 0;
/// clicks = 0;
/// target_clicks = 10;
/// time_limit = 180;  // 3 seconds
/// 
/// function endGame(_success) {
///     state = MG_ClickerState.RESOLVE;
///     result = { success: _success, clicks: clicks };
///     call_later(0.1, time_source_units_seconds, 
///         function() { encounter_ref.returnFromMinigame(result); });
/// }
///
/// --- Step Event ---
/// timer++;
/// if (timer > time_limit) endGame(false);
/// if (mouse_check_button_pressed(mb_left)) {
///     clicks++;
///     if (clicks >= target_clicks) endGame(true);
/// }
///
/// --- Draw_64 Event ---
/// draw_set_halign(fa_center);
/// draw_text(320, 180, "Clicks: " + string(clicks) + "/" + 
///     string(target_clicks));
/// draw_text(320, 200, "Time: " + 
///     string((time_limit - timer) div 60));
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
/// triggerEncounter("clicker");
///
/// ============================================================
