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
// CLAMP
//==================================================
x = clamp(x, home_x - wander_radius, home_x + wander_radius);