move_speed_walk = 1.5;
move_speed_run  = 4;
current_speed   = 0;
accel = 0.15;

screen_center_x = display_get_width() * 0.5;

facing = 1;

// Targeting
target = noone;
followers = [];
aim_buffer_frames = 0; // Buffer to prevent flickering between free and aim states
aim_lock_timer = 0;

current_state = PlayerStateFree;
active_beam = noone;

scr_set_lane(PLAYER_INDEX, PLAYER_SPACING); 
depth = -y;
