/// oMG_Baseball : Step
/// Main game loop - handles state machine and gameplay logic

elapsed_time++;

// === WAIT FOR THROW STATE ===
if (state == MG_BaseballState.WAIT_FOR_THROW) {
    timer++;
    
    if (timer >= throw_delay) {
        show_debug_message("[BASEBALL] Ball throwing! Timer: " + string(timer));
        state = MG_BaseballState.BALL_APPROACHING;
        timer = 0;
        ball_speed = 8;
    }
}

// === BALL APPROACHING STATE ===
if (state == MG_BaseballState.BALL_APPROACHING) {
    ball_y += ball_speed;
    
    // Check if ball enters swing zone
    if (ball_y >= player_y - 60) {
        state = MG_BaseballState.BALL_IN_SWING_ZONE;
    }
    
    // Check if ball passes player (miss)
    if (ball_y > player_y + 100) {
        endGame(false);
    }
}

// === BALL IN SWING ZONE ===
if (state == MG_BaseballState.BALL_IN_SWING_ZONE) {
    ball_y += ball_speed;
    
    // Input handling
    if (keyboard_check_pressed(vk_space) && swing_cooldown <= 0) {
        swing_ready = true;
        state = MG_BaseballState.THROW_ANIMATION;
        swing_cooldown = 30;
    }
    
    // Check if ball passed without swing
    if (ball_y > player_y + 100) {
        endGame(false);
    }
}

// === THROW ANIMATION STATE ===
if (state == MG_BaseballState.THROW_ANIMATION) {
    // Check if ball is still in catchable zone
    var distance = point_distance(player_x, player_y, ball_x, ball_y);
    
    if (distance < 80) {  // Catch radius
        endGame(true);
    } else {
        endGame(false);
    }
}

// Handle swing cooldown
if (swing_cooldown > 0) {
    swing_cooldown--;
}

// Time limit
if (elapsed_time >= time_limit && state != MG_BaseballState.RESOLVE) {
    endGame(false);
}

// Player movement (left/right)
var move_speed = 5;
if (keyboard_check(vk_left)) {
    player_x -= move_speed;
}
if (keyboard_check(vk_right)) {
    player_x += move_speed;
}

// Clamp player to bounds
player_x = clamp(player_x, 100, room_width - 100);
