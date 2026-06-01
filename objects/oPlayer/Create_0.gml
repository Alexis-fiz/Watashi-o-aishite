move_speed_walk = 1.5;
move_speed_run  = 4;
move_speed   = 0;
accel = 0.15;

screen_center_x = display_get_width() * 0.5;

facing = 1;

// Targeting
target = noone;
followers = [];
current_state = PlayerStateFree;
active_beam = noone;

scr_set_lane(PLAYER_INDEX, PLAYER_SPACING); 
depth = -y;


function player_serialize() {
    return {
        object : object_index,
        x : x,
        y : y,
        move_speed : move_speed,
        facing : facing,
		followers: followers
    };
}

function player_deserialize(_data) {
    x = _data.x;
    y = _data.y;
    move_speed = _data.move_speed;
    facing = _data.facing;
    followers = _data.followers
}

serialize = player_serialize;
deserialize = player_deserialize;
