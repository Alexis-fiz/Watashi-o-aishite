/// capture_manager.gml
// Centralized capture/contest state manager for school boys.

function scr_capture_manager_init(_inst) {
    with (_inst) {
        if (!variable_instance_exists(id, "love_progress"))    love_progress    = 0;
        if (!variable_instance_exists(id, "love_required"))    love_required    = LOVE_REQUIRED_DEFAULT;
        if (!variable_instance_exists(id, "being_targeted"))   being_targeted   = false;
        if (!variable_instance_exists(id, "captured"))         captured         = false;
        if (!variable_instance_exists(id, "contest_active"))   contest_active   = false;
        if (!variable_instance_exists(id, "contest_progress")) contest_progress = 0;
        if (!variable_instance_exists(id, "contest_required")) contest_required = CONTEST_REQUIRED;
    }
}

function scr_capture_manager_start_accumulation(_boy_inst) {
    with (_boy_inst) {
        being_targeted = true;
        love_progress  = 0;
    }
}

function scr_capture_manager_check_capture_threshold(_boy_inst) {
    with (_boy_inst) {
        return love_progress >= love_required;
    }
}

// Starts the contest. Progress begins at half the bar — balanced standoff.
function scr_capture_manager_start_contest(_boy_inst) {
    with (_boy_inst) {
        contest_active   = true;
        contest_progress = contest_required / 2;
    }
}

function scr_capture_manager_add_contest_progress(_boy_inst, _amount) {
    with (_boy_inst) {
        contest_progress = min(contest_progress + _amount, contest_required);
        return contest_progress >= contest_required;
    }
}

// Returns true once the player has filled the contest bar.
function scr_capture_manager_check_contest_won(_boy_inst) {
    with (_boy_inst) {
        return contest_active && contest_progress >= contest_required;
    }
}

// Returns true once the bar has drained to zero (girl wins).
function scr_capture_manager_check_contest_expired(_boy_inst) {
    with (_boy_inst) {
        return contest_active && contest_progress <= 0;
    }
}

// Drains the progress bar each step — scaled by number of girls fighting back.
// First girl: 1x drain. Each additional girl: +0.25x (diminishing returns).
function scr_capture_manager_update(_boy_inst) {
    with (_boy_inst) {
        if (contest_active) {
            var girl_count = array_length(alerted_girls);
            var multiplier = 1 + 0.25 * max(0, girl_count - 1);
            var drain_amount = CONTEST_DRAIN_RATE * multiplier;
            contest_progress = max(0, contest_progress - drain_amount);
        }
    }
}

function scr_capture_manager_end_contest(_boy_inst) {
    with (_boy_inst) {
        contest_active   = false;
        contest_progress = 0;
        girl_joining     = false;
    }
}

// Loss path: resets boy state so he can be targeted again this session.
function scr_capture_manager_fail_contest(_boy_inst) {
    if (!instance_exists(_boy_inst)) {
        show_debug_message("[CAPTURE] ERROR: scr_capture_manager_fail_contest called with destroyed instance");
        return;
    }

    // Destroy girls that joined.
    if (variable_instance_exists(_boy_inst, "alerted_girls")) {
        var _girls = _boy_inst.alerted_girls;
        for (var _i = 0; _i < array_length(_girls); _i++) {
            var _girl = _girls[_i];
            if (instance_exists(_girl)) {
                instance_destroy(_girl);
            }
        }
    }

    // Reset the boy so he can be targeted again.
    scr_capture_manager_reset(_boy_inst);
    with (_boy_inst) {
        girl_joining  = false;
        alert_nearby  = false;
        alerted_girls = [];
    }
}

// Win path: saves follower data, destroys joined girls, removes boy, starts encounter.
function scr_capture_manager_trigger_encounter(_boy_inst) {
    if (!instance_exists(_boy_inst)) {
        show_debug_message("[CAPTURE] ERROR: scr_capture_manager_trigger_encounter called with destroyed instance");
        return false;
    }

    var _encounter_id = variable_instance_exists(_boy_inst, "encounter_id")
        ? _boy_inst.encounter_id
        : getRandomEncounter();

    // Stash follower data on the encounter controller BEFORE the instance is destroyed.
    if (instance_exists(oEncounterController)) {
        oEncounterController.pending_follower = {
            sprite:       _boy_inst.sprite_index,
            guid:         _boy_inst.guid,
            x:            _boy_inst.x,
            y:            _boy_inst.y,
            hover_offset: random(1000)
        };
    } else {
        show_debug_message("[CAPTURE] ERROR: EncounterController does not exist");
        return false;
    }

    // Destroy girls that joined the contest.
    if (variable_instance_exists(_boy_inst, "alerted_girls")) {
        var _girls = _boy_inst.alerted_girls;
        for (var _i = 0; _i < array_length(_girls); _i++) {
            var _girl = _girls[_i];
            if (instance_exists(_girl)) {
                instance_destroy(_girl);
            }
        }
    }

    with (_boy_inst) { captureBoy(); }

    if (instance_exists(oEncounterController)) {
        var _enc_def = getEncounterDef(_encounter_id);
        oEncounterController.encounter_context = {
            difficulty:  is_undefined(_enc_def) ? 1 : _enc_def.difficulty,
            boy_guid:    oEncounterController.pending_follower.guid,
            boy_sprite:  oEncounterController.pending_follower.sprite
        };
        oEncounterController.startEncounter(_encounter_id);
        return true;
    }

    return false;
}

function scr_capture_manager_reset(_boy_inst) {
    with (_boy_inst) {
        being_targeted   = false;
        captured         = false;
        love_progress    = 0;
        contest_active   = false;
        contest_progress = 0;
    }
}
