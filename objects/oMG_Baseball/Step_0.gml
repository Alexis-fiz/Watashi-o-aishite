/// oMG_Baseball : Step
elapsed_time++;

// === RESOLVE ===
if (state == MG_BaseballState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === WAIT FOR THROW ===
if (state == MG_BaseballState.WAIT_FOR_THROW) {
    timer++;
    if (timer >= throw_delay) {
        ball_ref = instance_create_layer(room_width div 2, 60, "Instances", oBaseball);
        ball_ref.manager = id;
        state = MG_BaseballState.BALL_APPROACHING;
        show_debug_message("[BASEBALL] Ball thrown! ball=" + string(ball_ref));
    }
    exit;
}

// Guard: child objects destroyed unexpectedly (only checks once ball is in play)
if (!instance_exists(ball_ref) || !instance_exists(batter_ref)) {
    endGame(false);
    exit;
}

// === BALL APPROACHING ===
if (state == MG_BaseballState.BALL_APPROACHING) {
    if (ball_ref.y >= batter_ref.y - 100) {
        state = MG_BaseballState.BALL_IN_SWING_ZONE;
    }
    if (ball_ref.y > batter_ref.y + 80) {
        endGame(false);
    }
    exit;
}

// === BALL IN SWING ZONE ===
if (state == MG_BaseballState.BALL_IN_SWING_ZONE) {
    if (keyboard_check_pressed(vk_space)) {
        var dist = point_distance(ball_ref.x, ball_ref.y, batter_ref.x, batter_ref.y);
        batter_ref.is_swinging = true;
        endGame(dist < swing_radius);
        exit;
    }
    if (ball_ref.y > batter_ref.y + 80) {
        endGame(false);
    }
    exit;
}

// Time limit fallback
if (elapsed_time >= time_limit) {
    endGame(false);
}
