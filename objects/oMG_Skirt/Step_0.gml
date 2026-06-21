/// oMG_Skirt : Step
elapsed_time++;

// === RESOLVE ===
if (state == MG_SkirtState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === COUNTDOWN ===
if (state == MG_SkirtState.COUNTDOWN) {
    timer++;
    if (timer >= countdown_dur) {
        state = MG_SkirtState.PLAYING;
        show_debug_message("[SKIRT] Playing!");
    }
    exit;
}

// === PLAYING ===

// Speed ramp: the longer the player waits, the faster the hands oscillate
hand_speed = 0.04 + elapsed_time * 0.00015;
hand_t    += hand_speed;

// timing_bar: sin peaks at 1 when hand_t = pi/2 + 2k*pi
// Map [-1..1] → [0..1] so the bar fills and empties with each cycle
timing_bar = (sin(hand_t) + 1) * 0.5;

// Push y_offset to hands — negative so up = smaller screen y (hands lift toward skirt hem)
var _amp = 42;
var _offset = -sin(hand_t) * _amp;
if (instance_exists(hand_l)) hand_l.y_offset = _offset;
if (instance_exists(hand_r)) hand_r.y_offset = _offset;

// Detect player click
if (mouse_check_button_pressed(mb_left)) {
    if (timing_bar >= SKIRT_HIT_THRESHOLD) {
        endGame(true);
    } else {
        endGame(false);
    }
    exit;
}

// Time limit
if (elapsed_time > SKIRT_TIME_LIMIT) {
    endGame(false);
}
