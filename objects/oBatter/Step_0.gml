/// oBatter : Step
if (!is_swinging) {
    if (keyboard_check(vk_left))  x -= move_speed;
    if (keyboard_check(vk_right)) x += move_speed;
    x = clamp(x, 60, room_width - 60);
}

if (is_swinging) {
    swing_timer++;
    if (swing_timer >= swing_duration) {
        is_swinging = false;
        swing_timer = 0;
    }
}