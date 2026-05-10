function PlayerStateFree() {
    var move_dir = 0;

    if (keyboard_check(ord("A")) || keyboard_check(vk_left)) {
        move_dir -= 1;
    }

    if (keyboard_check(ord("D")) || keyboard_check(vk_right)) {
        move_dir += 1;
    }


    var hover_target = collision_point(
        mouse_x,
        mouse_y,
        oSchoolBoy,
        true,   // precise collision
        true    // notme
    );

    if (hover_target != noone) {
        target = hover_target;
        current_state = playerStateAim;
        aim_buffer_frames = 6; // Buffer frames to prevent flickering
    }

    var is_sprinting = keyboard_check(vk_shift);

    var base_speed = move_speed_run;

    if (is_sprinting) {
        base_speed *= 1.5;
    }

    var target_speed = 0;

    if (move_dir != 0) {
        target_speed = base_speed;
    }

    current_speed = lerp(
        current_speed,
        target_speed,
        accel
    );

    var move_amount = move_dir * current_speed;

    if (!place_meeting(x + move_amount, y, oWall)) {
        x += move_amount;
    }

    if (move_dir != 0) {
        facing = move_dir;
    }

    image_xscale = facing;
}