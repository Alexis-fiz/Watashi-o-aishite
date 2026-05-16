if (!instance_exists(target)) {
    instance_destroy();
    exit;
}

if (!instance_exists(owner)) {
    instance_destroy();
    exit;
}

// sync start (eyes position)
var eye_y = owner.y - 224;

var left_eye_x  = owner.x - 10;
var right_eye_x = owner.x + 10;

// 0 → 1 over 1 second
progress += 1 / travel_time;

if (progress >= 1) {
    progress = 1;

    // 💥 ONLY NOW APPLY GAMEPLAY EFFECT
    with (target) {
        being_targeted = true;
    }
}

