if (!instance_exists(target)) {
    instance_destroy();
    exit;
}

if (!instance_exists(owner)) {
    instance_destroy();
    exit;
}

// Destroy beam if player releases the button
if (!owner.holding_beam) {
    instance_destroy();
    exit;
}

// sync start (eyes position)
var eye_y = owner.y - 224;

var left_eye_x  = owner.x - 10;
var right_eye_x = owner.x + 10;

time_accumulated += delta_time / 1000;
progress = scr_beam_progress(self);

if (scr_beam_has_reached_target(self)) {
    progress = 1;

    // 💥 ONLY NOW APPLY GAMEPLAY EFFECT
    with (target) {
        being_targeted = true;
    }
}

