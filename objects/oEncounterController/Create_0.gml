/// oEncounterController : Create
enum EncounterState {
    IDLE,
    TRANSITIONING,
    IN_MINIGAME
}

state = EncounterState.IDLE;
current_encounter = undefined;
current_encounter_id = undefined;

world_snapshot = [];
return_room = -1;
last_result = undefined;
pending_follower = undefined;
encounter_context = {};
minigame_watchdog_timer = 0;

/// Start an encounter by ID from registry
function startEncounter(_id) {
    current_encounter_id = _id;
    current_encounter = getEncounterDef(_id);
    minigame_watchdog_timer = 0;

    if (!is_struct(encounter_context)) {
        encounter_context = {};
    }

    show_debug_message("[ENCOUNTER] Starting encounter: " + _id);

    if (is_undefined(current_encounter)) {
        show_debug_message("[ENCOUNTER] ERROR: Encounter '" + _id + "' not found in registry!");
        return false;
    }

    show_debug_message("[ENCOUNTER] Encounter object: " + string(current_encounter.obj));
    state = EncounterState.TRANSITIONING;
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
    show_debug_message("[ENCOUNTER] Restoring world state: " + string(len) + " objects");

    // Persistent rooms preserve existing instances — destroy them before recreating from snapshot
    with (oSerializable) instance_destroy();

    for (var i = 0; i < len; i++) {
        var data = world_snapshot[i];

        if (!is_struct(data)) {
            show_debug_message("[ENCOUNTER] ERROR: Corrupted save data at index " + string(i) + " - not a struct");
            continue;
        }

        if (!variable_struct_exists(data, "object")) {
            show_debug_message("[ENCOUNTER] ERROR: Corrupted save data at index " + string(i) + " - missing object field");
            continue;
        }

        if (!variable_struct_exists(data, "x") || !variable_struct_exists(data, "y")) {
            show_debug_message("[ENCOUNTER] ERROR: Corrupted save data at index " + string(i) + " - missing position");
            continue;
        }

        var inst = instance_create_layer(
            data.x,
            data.y,
            "Instances",
            data.object
        );

        if (variable_instance_exists(inst, "deserialize")) {
            if (is_callable(inst.deserialize)) {
                inst.deserialize(data);
            } else {
                show_debug_message("[ENCOUNTER] WARNING: " + string(data.object) + " has deserialize but not callable");
            }
        } else {
            show_debug_message("[ENCOUNTER] WARNING: " + string(data.object) + " has no deserialize() function");
        }
    }
}

/// Called by minigame when it completes - handle result and return to overworld
function returnFromMinigame(_result) {
    last_result = _result;
    state = EncounterState.TRANSITIONING;
    encounter_context = {};

    show_debug_message("[ENCOUNTER] Minigame completed! Result: " + string(_result.success));
    show_debug_message("[ENCOUNTER] Returning to room: " + string(return_room));

    with (oMinigameHost) instance_destroy();

    global.targetRoom = return_room;
    global.scene_mode = "returning";
    // pending_follower is consumed by spawnCurrentFloor after the world restores in the correct room

    startTransition(TRANS_TYPE.SLIDE);
}
