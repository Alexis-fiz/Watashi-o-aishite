/// oKissTeacher : Create
// Display state driven by own state machine; manager reads phase to detect catches.
manager    = noone;
walk_dir   = 1;    // 1 = left→right,  -1 = right→left  (set by manager before step runs)
walk_speed = 1.5;
look_at_x  = 320;  // x position where the look sequence triggers (set by manager)

phase       = KISS_T_WALKING;
phase_timer = 0;
has_looked  = false;   // only triggers the look sequence once per pass

walk_cycle = 0;
