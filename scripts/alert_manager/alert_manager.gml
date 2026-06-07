/// scr_alert_manager.gml
// Centralized alert/join/recovery helper for school girls.

function scr_alert_manager_init(_inst) {
    with (_inst) {
        if (!variable_instance_exists(id, "alert_recover_timer")) alert_recover_timer = 0;
        if (!variable_instance_exists(id, "alert_join_timer"))    alert_join_timer    = -1;
        if (!variable_instance_exists(id, "joined"))              joined              = false;
        if (!variable_instance_exists(id, "alerted"))             alerted             = false;
        if (!variable_instance_exists(id, "alert_target"))        alert_target        = noone;
    }
}

function scr_alert_manager_set_alert(_inst, _target, _join_delay, _recover_time) {
    if (!instance_exists(_inst))   return;
    if (!instance_exists(_target)) return;
    with (_inst) {
        alerted          = true;
        alert_target     = _target;
        alert_join_timer = _join_delay;
        joined           = false;
        alert_recover_timer = _recover_time;
    }
}

function scr_alert_manager_clear_alert(_inst) {
    if (!instance_exists(_inst)) return;
    with (_inst) {
        alerted          = false;
        alert_target     = noone;
        alert_join_timer = -1;
        joined           = false;
    }
}

function scr_alert_manager_update(_inst) {
    if (!instance_exists(_inst)) return;
    with (_inst) {
        if (alert_recover_timer > 0) {
            alert_recover_timer--;
        }

        if (alerted) {
            if (!joined) {
                if (alert_join_timer > 0) {
                    alert_join_timer--;
                } else if (alert_join_timer == 0) {
                    joined           = true;
                    alert_join_timer = -1;
                }
            }

            if (instance_exists(alert_target)) {
                var dir = sign(alert_target.x - x);
                if (dir != 0) {
                    facing      = dir;
                    image_xscale = dir;
                }
            }
        } else {
            if (joined) {
                joined           = false;
                alert_join_timer = -1;
            }
            image_xscale = facing;
        }
    }
}
