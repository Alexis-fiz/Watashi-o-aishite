function PlayerStateFree() {

    var going_left = keyboard_check(ord("A")) || keyboard_check(vk_left);
    var going_right = keyboard_check(ord("D")) || keyboard_check(vk_right);
    var is_sprinting = keyboard_check(vk_shift);

    var base_speed = move_speed_run;
    var move_dir = going_right - going_left;

    if (is_sprinting) base_speed *= 1.5;

    var target_speed = (move_dir != 0) ? base_speed : 0;

    move_speed = lerp(move_speed, target_speed, accel);

    if (!place_meeting(x + move_dir * move_speed, y, oWall)) {
        x += move_dir * move_speed;
    }

    facing = (move_dir != 0) ? move_dir : facing;
    image_xscale = facing;

    // Animation / Sprite State
    if (move_dir == 0)
    {
        if (sprite_index != sPlayer)
        {
            sprite_index = sPlayer;
			image_speed = 1
            image_index = 0;
        }
    }
    else if (is_sprinting)
    {
        if (sprite_index != sPlayerWalk)
        {
            sprite_index = sPlayerWalk;
			image_speed = 2
            image_index = 0;
        }
    }
    else
    {
        if (sprite_index != sPlayerWalk)
        {
            sprite_index = sPlayerWalk;
			image_speed = 1
            image_index = 0;
        }
    }

    var hover_target = collision_point(mouse_x, mouse_y, oSchoolBoy, true, true);

    if (hover_target != noone) {
        target = hover_target;
    }

    if (hover_target != noone && holding_beam) {
        current_state = PlayerStateAim;
        return;
    }
}