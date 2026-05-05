function PlayerStateFree() {
    // Movement with A/D keys or arrow keys
    var move_dir = 0;
    if (keyboard_check(ord("A")) || keyboard_check(vk_left)) move_dir -= 1;
    if (keyboard_check(ord("D")) || keyboard_check(vk_right)) move_dir += 1;

    // Hover detection for oSchoolBoy
    var hover_target = noone;
    if (instance_exists(oSchoolBoy)) {
        var nearest = instance_nearest(mouse_x, mouse_y, oSchoolBoy);
        if (point_distance(mouse_x, mouse_y, nearest.x, nearest.y) < 32) {
            hover_target = nearest;
        }
    }
    if (hover_target != noone && move_dir == 0) {
        // Hovering over a boy stops movement and changes sprite
        target = hover_target;
        sprite_index = sPlayer;
        current_speed = lerp(current_speed, 0, accel);

        if (mouse_check_button_pressed(mb_left)) {
            current_state = playerStateBeam;
			show_debug_message(hover_target)

        }

        return;
    }

    // Not hovering, or player chose to move: reset hover state
    target = noone;

    // Check for sprint (Shift key)
    var is_sprinting = keyboard_check(vk_shift);
    var base_speed = move_speed_run;
    if (is_sprinting) {
        base_speed *= 1.5;
    }

    // Target speed based on input
    var target_speed = (move_dir != 0) ? base_speed : 0;
    current_speed = lerp(current_speed, target_speed, accel);

    // Calculate intended movement
    var move_amount = move_dir * current_speed;

    // Check for collision with oWall
    if (!place_meeting(x + move_amount, y, oWall)) {
        x += move_amount;
    }

    // Update facing direction and sprite flip
    if (move_dir != 0) {
        facing = move_dir;
    }
    image_xscale = facing;
}