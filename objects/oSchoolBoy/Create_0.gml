
wander_radius = 240;
move_speed = 1;
moving = true;

target_x = x;
home_x = x;

wait_timer = irandom_range(60, 100);
wait_min = 20;
wait_max = 60;

love_progress = 0;
love_required = 100;
being_targeted = false;
captured = false;

alert_nearby = false;
alerted_girls = [];

movement_pause_timer = 0;

facing = 1;
image_xscale = 1;

scr_set_lane(0, LANE_SPACING);
depth = -y;

function boy_serialize() {
    return {
        object : object_index,
        x : x,
        y : y,
    };
}

function boy_deserialize(_data) {
    x = _data.x;
    y = _data.y;
}


serialize = boy_serialize;
deSerialize = boy_deserialize;
