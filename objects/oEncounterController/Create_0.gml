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

world_snapshot = [];
return_room = -1;

is_restoring = false;

function goToMinigameRoom() {
	global.targetRoom = rm_minigame;
    global.scene_mode = "minigame";
	return_room = room;
	saveWorldState();
	startTransition(TRANS_TYPE.SLIDE);
}

function saveWorldState() {
    world_snapshot = [];
    with (oSerializable) {
        var data = serialize();
        array_push(oEncounterController.world_snapshot, data);
    }
}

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
