/// oKissTeacher : Step
switch (phase) {
    case KISS_T_WALKING:
        x += walk_dir * walk_speed;
        walk_cycle += 8;
        if (!has_looked) {
            var _past_zone = (walk_dir == 1 && x >= look_at_x) || (walk_dir == -1 && x <= look_at_x);
            if (_past_zone) {
                has_looked  = true;
                phase       = KISS_T_WARNING;
                phase_timer = 0;
            }
        }
        // Destroy once fully off-screen
        if (walk_dir == 1  && x > room_width + 80) instance_destroy();
        if (walk_dir == -1 && x < -80) instance_destroy();
        break;

    case KISS_T_WARNING:
        phase_timer++;
        if (phase_timer >= 20) {
            phase       = KISS_T_LOOKING;
            phase_timer = 0;
        }
        break;

    case KISS_T_LOOKING:
        phase_timer++;
        if (phase_timer >= 50) {
            phase       = KISS_T_TURNING;
            phase_timer = 0;
        }
        break;

    case KISS_T_TURNING:
        phase_timer++;
        if (phase_timer >= 20) {
            phase       = KISS_T_WALKING;
            phase_timer = 0;
        }
        break;
}
