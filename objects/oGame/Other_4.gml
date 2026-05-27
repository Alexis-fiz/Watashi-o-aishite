if (!instance_exists(oCamera)) {
    instance_create_layer(0, 0, "Instances", oCamera);
}

var room_name = room_get_name(room);

if (variable_struct_exists(global.RoomResolutionMap, room_name)) {
    var preset = variable_struct_get(
        global.RoomResolutionMap,
        room_name
    );
    scr_set_internal_resolution(
        preset.w,
        preset.h
    );
} else {
    scr_set_internal_resolution(
        RESOLUTION_WIDTH,
        RESOLUTION_HEIGHT
    );
}