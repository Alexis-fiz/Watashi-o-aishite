/// oMG_Cafeteria : Step
elapsed_time++;

// === RESOLVE ===
if (state == MG_CafeteriaState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === COUNTDOWN ===
if (state == MG_CafeteriaState.COUNTDOWN) {
    timer++;
    if (timer >= countdown_dur) {
        state       = MG_CafeteriaState.PLAYING;
        timer       = 0;
        spawn_timer = 0;
        show_debug_message("[CAFETERIA] Playing!");
    }
    exit;
}

// Guard: girl destroyed unexpectedly
if (!instance_exists(girl_ref)) {
    endGame(false);
    exit;
}

// === PLAYING ===
timer++;

// Spawn students, ramping up frequency over time
spawn_timer++;
if (spawn_timer >= spawn_interval) {
    spawnStudent();
    spawn_timer    = 0;
    spawn_interval = max(45, spawn_interval - 8);
}

// Clean up off-screen students
for (var i = array_length(students) - 1; i >= 0; i--) {
    var st = students[i];
    if (!instance_exists(st) || st.x < -60 || st.x > room_width + 60) {
        if (instance_exists(st)) instance_destroy(st);
        array_delete(students, i, 1);
    }
}

// Distance-based collision — students bump the girl and jolt her tray
for (var i = 0; i < array_length(students); i++) {
    var st = students[i];
    if (instance_exists(st) && !st.has_hit) {
        var dist = point_distance(girl_ref.x, girl_ref.y, st.x, st.y);
        if (dist < 32) {
            girl_ref.tilt_vel += st.move_dir * 45;
            st.has_hit = true;
            show_debug_message("[CAFETERIA] Student hit! tilt_vel=" + string(girl_ref.tilt_vel));
        }
    }
}

// Fail: tray tipped past limit
if (abs(girl_ref.tilt) >= 100) {
    endGame(false);
    exit;
}

// Win: survived the full duration
if (timer >= time_limit) {
    endGame(true);
    exit;
}
