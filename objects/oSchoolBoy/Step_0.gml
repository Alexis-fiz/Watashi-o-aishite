//==================================================
// WANDER / MOVEMENT
//==================================================

// Wait before choosing a new target
if (wait_timer > 0) {
    wait_timer--;
} else {
    if (movement_pause_timer > 0) {
        movement_pause_timer--;
    } else if (moving) {
        // Pick new point when reached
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

// Clamp movement range
x = clamp(x, home_x - wander_radius, home_x + wander_radius);

//==================================================
// BEAM STATE CHECK
//==================================================
var beam_active =
    instance_exists(oPlayer)
    && variable_instance_exists(oPlayer, "holding_beam")
    && oPlayer.holding_beam;

//==================================================
// TARGETED / LOVE SYSTEM
//==================================================
if (being_targeted) {
    if (beam_active) {
        //--------------------------------------------------
        // FIRST TIME ALERT
        //--------------------------------------------------
        if (!alert_nearby) {
            alert_nearby = true;
            alerted_girls = [];
            join_timer = join_delay;
            girl_joining = false;
            var cam = view_camera[0];
            var vx = camera_get_view_x(cam);
            var vy = camera_get_view_y(cam);
            var vw = camera_get_view_width(cam);
            var vh = camera_get_view_height(cam);
            with (oSchoolGirl) {
                if (x >= vx && x <= vx + vw && y >= vy && y <= vy + vh) {
                    var already_added = false;
                    for (var i = 0; i < array_length(other.alerted_girls); i++) {
                        if (other.alerted_girls[i] == id) {
                            already_added = true;
                            break;
                        }
                    }
                    if (!already_added) {
                        array_push(other.alerted_girls, id);
                    }
                }
            }
        }
        //--------------------------------------------------
        // APPLY ALERT
        //--------------------------------------------------
        for (var i = 0; i < array_length(alerted_girls); i++) {
            var girl = alerted_girls[i];
            if (instance_exists(girl)) {
                scr_alert_manager_set_alert(girl, id, join_delay, 60);
            }
        }
        //--------------------------------------------------
        // GIRL JOIN DELAY
        //--------------------------------------------------
        if (alert_nearby && !girl_joining) {
            join_timer -= 1;
            if (join_timer <= 0 && array_length(alerted_girls) > 0) {
                girl_joining = true;
                being_targeted = false;
                for (var i = 0; i < array_length(alerted_girls); i++) {
                    var girl = alerted_girls[i];
                    if (instance_exists(girl)) {
                        scr_alert_manager_set_alert(girl, id, 0, 60);
                    }
                }
            }
        }
        //--------------------------------------------------
        // LOVE BUILDUP
        //--------------------------------------------------
        if (!girl_joining) {
            sprite_index = sBoyHit;
            love_progress += 1;
            if (love_progress >= love_required) {
                love_progress = love_required;
                captured = true;
                being_targeted = false;
            }
        } else {
            sprite_index = sSchoolBoy;
        }
    }
}

if ((!being_targeted && !girl_joining) || !beam_active) {
	sprite_index = sSchoolBoy;
    being_targeted = false;
    girl_joining = false;
    join_timer = -1;
    for (var i = 0; i < array_length(alerted_girls); i++) {
        var girl = alerted_girls[i];

        if (instance_exists(girl)) {
            scr_alert_manager_clear_alert(girl);
        }
    }
    alerted_girls = [];
    alert_nearby = false;
}

//==================================================
// CAPTURED
//==================================================
if (captured) {
    scr_set_lane(PLAYER_INDEX, LANE_SPACING);
    var follower = {
        sprite: sSchoolBoy,
        x: x,
        y: y,
        hover_offset: random(1000)
    };
    array_push(oPlayer.followers, follower);

    // cleanup girls
    for (var i = 0; i < array_length(alerted_girls); i++) {
        var girl = alerted_girls[i];
        if (instance_exists(girl)) {
            scr_alert_manager_clear_alert(girl);
        }
    }
    instance_destroy();
}