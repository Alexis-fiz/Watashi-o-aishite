/// oCafeteriaStudent : Create
manager  = noone;
move_dir = 1;      // 1 = moving right, -1 = moving left (set by manager on spawn)
spd      = 3;      // pixels per frame (set by manager on spawn)
has_hit  = false;  // true after bumping the girl — prevents double-hits
wobble_t = random(360);  // walking animation phase
