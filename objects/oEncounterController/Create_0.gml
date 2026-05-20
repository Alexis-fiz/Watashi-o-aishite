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

function saveWorldState() {
    world_snapshot = [];
	return_room = room;
    with (oSerializable) {
        var data = serialize();
        array_push(oEncounterController.world_snapshot, data);
    }
}

function BeginEncounter(_target, _minigame_id)
{
    if (state != EncounterState.IDLE)
        return;
    current_encounter = {
        target_data : _target.Serialize(),
        minigame_id : _minigame_id,
        return_room : room,
        result : undefined
    };
    state = EncounterState.TRANSITION_OUT;
    StartEncounterTransition();
}
