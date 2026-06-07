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

    ensureFloorRuntimeExists(floor_id);

    var def     = global.floor_defs[$ floor_id];
    var runtime = global.floor_runtime[$ floor_id];

    if (global.scene_mode == "returning") {
        oEncounterController.restoreWorldState();

        // Resolve the captured boy: add as follower on success, respawn on failure
        if (!is_undefined(oEncounterController.pending_follower)) {
            var _pf = oEncounterController.pending_follower;
            if (oEncounterController.last_result.success) {
                if (instance_exists(oPlayer) && array_length(oPlayer.followers) < FOLLOWER_MAX_COUNT) {
                    array_push(oPlayer.followers, _pf);
                }
            } else {
                // Unmark from removed so boy respawns on future floor visits
                var _r = global.floor_runtime[$ floor_id];
                for (var _i = 0; _i < array_length(_r.removed); _i++) {
                    if (_r.removed[_i] == _pf.guid) {
                        array_delete(_r.removed, _i, 1);
                        break;
                    }
                }
                var _boy = instance_create_layer(_pf.x, _pf.y, "Instances", oSchoolBoy);
                _boy.guid = _pf.guid;
            }
            oEncounterController.pending_follower = undefined;
        }

        global.scene_mode = "normal";
        return;
    }

    if (global.scene_mode == "minigame") {
        return;
    }

    if (global.scene_mode == "normal") {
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