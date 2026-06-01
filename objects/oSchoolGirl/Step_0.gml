//==================================================
// RECOVERY TIMER
//==================================================
if (alert_recover_timer > 0) {
    alert_recover_timer--;
}

//==================================================
// WANDER SYSTEM (ONLY WHEN READY)
//==================================================
if (!alerted && alert_recover_timer <= 0) {
    if (wait_timer > 0) {
        wait_timer--;
    } else {
        if (moving) {
            if (abs(x - target_x) < 2) {
                target_x = home_x + random_range(-wander_radius, wander_radius);
                wait_timer = irandom_range(wait_min, wait_max);
            }
            var dir = sign(target_x - x);
            if (dir != 0) {
                facing = dir;
                image_xscale = facing;
            }
            x += dir * move_speed;
        }
    }
}

//==================================================
// ALERT BEHAVIOR (FREEZE MOVEMENT)
//==================================================
// Delegate alert/join/recovery behavior to centralized manager
scr_alert_manager_update(id);

//==================================================
// GIRL BEAM
//==================================================
if (joined && alert_target != noone && instance_exists(alert_target)) {
    if (!instance_exists(girl_beam)) {
        girl_beam = instance_create_layer(x, y, "FX", oGirlBeam);
        girl_beam.target = alert_target;
        girl_beam.owner  = id;
    }
} else {
    if (instance_exists(girl_beam)) {
        instance_destroy(girl_beam);
    }
    girl_beam = noone;
}

//==================================================
// CLAMP
//==================================================
x = clamp(x, home_x - wander_radius, home_x + wander_radius);