/// oMG_Kiss : Step
elapsed_time++;

// === RESOLVE ===
if (state == MG_KissState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === COUNTDOWN ===
if (state == MG_KissState.COUNTDOWN) {
    timer++;
    if (timer >= countdown_dur) {
        state = MG_KissState.PLAYING;
        show_debug_message("[KISS] Playing!");
    }
    exit;
}

// Guard
if (!instance_exists(girl_ref) || !instance_exists(boy_ref)) {
    endGame(false);
    exit;
}

// === PLAYING ===

is_kissing = mouse_check_button(mb_left);

// Kiss progress fills while holding, slightly drains when not
if (is_kissing) {
    kiss_progress++;
} else {
    kiss_progress = max(0, kiss_progress - 1);
}

// Push state to characters
girl_ref.is_kissing = is_kissing;
boy_ref.is_kissing  = is_kissing;

// Check caught by any teacher
for (var _i = array_length(teacher_refs) - 1; _i >= 0; _i--) {
    var _t = teacher_refs[_i];
    if (!instance_exists(_t)) {
        array_delete(teacher_refs, _i, 1);
        continue;
    }
    if (_t.phase == KISS_T_LOOKING && is_kissing) {
        endGame(false);
        exit;
    }
}

// Win: held kiss long enough
if (kiss_progress >= kiss_required) {
    endGame(true);
    exit;
}

// Safety time limit
if (elapsed_time > 660) {
    endGame(false);
}
