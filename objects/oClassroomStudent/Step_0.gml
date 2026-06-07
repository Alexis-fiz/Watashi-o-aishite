/// oClassroomStudent : Step
// is_moving is checked by the manager — any held direction key = caught during LOOKING_AT
is_moving = keyboard_check(vk_left) || keyboard_check(vk_right);

if (keyboard_check(vk_right)) { x += move_speed; facing_dir =  1; }
if (keyboard_check(vk_left))  { x -= move_speed; facing_dir = -1; }
x = clamp(x, 40, room_width - 40);

if (is_moving) {
    walk_cycle += 12;
} else {
    walk_cycle = lerp(walk_cycle, 0, 0.25);  // ease back to idle pose when stopped
}
