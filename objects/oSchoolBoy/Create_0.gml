guid = ""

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

girl_joining = false;
join_timer = -1;
join_delay = NPC_GIRL_JOIN_DELAY;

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

function captureBoy() {
    var runtime =
        global.floor_runtime[$ global.current_floor_id];
    array_push(runtime.removed, guid);
    instance_destroy();
}


serialize = boy_serialize;
deserialize = boy_deserialize;

scr_capture_manager_init(id);
