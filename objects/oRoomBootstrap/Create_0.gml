function ensureFloorRuntimeExists(_floor_id) {
    if (!variable_struct_exists(global.floor_runtime, _floor_id)) {
        global.floor_runtime[$ _floor_id] = {
            removed: [],
            modified: {}
        };
    }
}

function spawnCurrentFloor() {
    var floor_id = global.current_floor_id;

    var def = global.floor_defs[$ floor_id];
    var runtime = global.floor_runtime[$ floor_id];

    ensureFloorRuntimeExists(floor_id);

    if (global.scene_mode == "returning") {
        restoreWorldState();
        global.scene_mode = "normal";
        return;
    }

    if (global.scene_mode == "minigame") {
        return;
    }
	
	if (global.scene_mode == "initial") {
	    spawnPlayer(def);
	    spawnBoys(def, runtime);
	    spawnGirls(def, runtime);
	}
}

function spawnPlayer(_def) {
    instance_create_layer(
        _def.player_spawn.x,
        _def.player_spawn.y,
        "Instances",
        oPlayer
    );
}

function spawnBoys(_def, _runtime) {
    var boys = _def.boys;
    for (var i = 0; i < array_length(boys); i++) {
        var data = boys[i];
        if (array_contains(_runtime.removed, data.guid)) {
            continue;
        }
        var inst = instance_create_layer(
            data.x,
            data.y,
            "Instances",
            data.object
        );
        inst.guid = data.guid;
    }
}

function spawnGirls(_def, _runtime) {
    var girls = _def.girls;
    for (var i = 0; i < array_length(girls); i++) {
        var data = girls[i];
        if (array_contains(_runtime.removed, data.guid)) {
            continue;
        }
        var inst = instance_create_layer(
            data.x,
            data.y,
            "Instances",
            data.object
        );
        inst.guid = data.guid;
    }
}