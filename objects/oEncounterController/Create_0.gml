/// oEncounterController : Create
enum EncounterState {
    IDLE,
    TRANSITION_OUT,
    LOADING_MINIGAME,
    IN_MINIGAME,
    TRANSITION_IN,
    RESTORING
}

state = EncounterState.IDLE;
current_encounter = undefined;
current_encounter_id = undefined;

world_snapshot = [];
return_room = -1;
last_result = undefined;
pending_follower = undefined;

is_restoring = false;

/// Start an encounter by ID from registry
function startEncounter(_id) {
    current_encounter_id = _id;
    current_encounter = getEncounterDef(_id);
    
    show_debug_message("[ENCOUNTER] Starting encounter: " + _id);
    
    if (is_undefined(current_encounter)) {
        show_debug_message("[ENCOUNTER] ERROR: Encounter '" + _id + "' not found in registry!");
        return false;
    }
    
    show_debug_message("[ENCOUNTER] Encounter object: " + string(current_encounter.obj));
    state = EncounterState.TRANSITION_OUT;
    goToMinigameRoom();
    return true;
}

/// Transition to minigame room and save world state
function goToMinigameRoom() {
	global.targetRoom = rm_minigame;
    global.scene_mode = "minigame";
	return_room = room;
	saveWorldState();
	startTransition(TRANS_TYPE.SLIDE);
}

/// Save all serializable objects before entering minigame
function saveWorldState() {
    world_snapshot = [];
    var count = 0;
    with (oSerializable) {
        var data = serialize();
        array_push(oEncounterController.world_snapshot, data);
        count++;
    }
    show_debug_message("[ENCOUNTER] Saved world state: " + string(count) + " serializable objects");
}

/// Restore all serializable objects after minigame
function restoreWorldState() {
    var len = array_length(world_snapshot);
    for (var i = 0; i < len; i++) {
        var data = world_snapshot[i];
        var inst = instance_create_layer(
            data.x,
            data.y,
            "Instances",
            data.object
        );
        inst.deserialize(data);
    }
}

/// Called by minigame when it completes - handle result and return to overworld
function returnFromMinigame(_result) {
    last_result = _result;
    state = EncounterState.TRANSITION_IN;

    show_debug_message("[ENCOUNTER] Minigame completed! Result: " + string(_result.success));
    show_debug_message("[ENCOUNTER] Returning to room: " + string(return_room));

    // Destroy minigame host and any remaining minigame instances
    with (oMinigameHost) instance_destroy();

    global.targetRoom = return_room;
    global.scene_mode = "overworld";
    restoreWorldState();

    if (!is_undefined(pending_follower)) {
        if (_result.success) {
            // Boy captured — add him as a follower on the restored player.
            if (instance_exists(oPlayer)) {
                array_push(oPlayer.followers, pending_follower);
            }
        } else {
            // Minigame failed — re-spawn the boy with fresh state so the player can try again.
            // Create_0 initialises love_progress = 0 automatically.
            instance_create_layer(pending_follower.x, pending_follower.y, "Instances", oSchoolBoy);
        }
        pending_follower = undefined;
    }

    startTransition(TRANS_TYPE.SLIDE);
}
