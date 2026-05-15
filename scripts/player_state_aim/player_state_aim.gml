function playerStateAim() {

    //--------------------------------------------------
    // PLAYER LOCKED IN AIM MODE
    //--------------------------------------------------
    sprite_index = sPlayer;

    //--------------------------------------------------
    // VALID TARGET CHECK
    //--------------------------------------------------
    if (target == noone || !instance_exists(target)) {
        current_state = PlayerStateFree;
        target = noone;
        return;
    }

    //--------------------------------------------------
    // TARGET BEHAVIOR
    //--------------------------------------------------
    with (target) {
        if (movement_pause_timer <= 0) {
            movement_pause_timer = 50;
        }
        being_targeted = true;
    }

    //--------------------------------------------------
    // TARGET LOOKS AT PLAYER
    //--------------------------------------------------
    var turn_direction = x - target.x;

    if (turn_direction != 0) {
        target.facing = sign(turn_direction);
    }

    target.image_xscale = target.facing;

    //--------------------------------------------------
    // HOLDING BEAM
    //--------------------------------------------------
    holding_beam = mouse_check_button(mb_left);


    //--------------------------------------------------
    // AIM BUFFER TIMER
    //--------------------------------------------------
    if (aim_buffer_frames > 0) {
        aim_buffer_frames--;
    }

    //--------------------------------------------------
    // CURRENT HOVER TARGET
    //--------------------------------------------------
    var hover_target = collision_point(
        mouse_x,
        mouse_y,
        oSchoolBoy,
        true,
        true
    );

    //--------------------------------------------------
    // DETERMINE IF AIM SHOULD STOP
    //--------------------------------------------------
    var stop_aiming = false;

    // Released mouse button
    if (!mouse_check_button(mb_left)) {
        stop_aiming = true;
    }

    // Mouse left target
    if (hover_target != target && aim_buffer_frames == 0) {
        stop_aiming = true;
    }

    //--------------------------------------------------
    // EXIT AIM STATE
    //--------------------------------------------------
    if (stop_aiming) {
        current_state = PlayerStateFree;
        if (target != noone && instance_exists(target)) {
            with (target) {
                being_targeted = false;
                movement_pause_timer = 0;
            }
        }
        target = noone;
        holding_beam = false;
        return;
    }
    return;
}