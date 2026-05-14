finalCamX = 0;
finalCamY = 0;

camTrailSpeed = 0.25;


//==================================================
// CAMERA MODES
//==================================================
mode = "follow"; // follow | focus | move

target = noone;

move_target_x = 0;
move_target_y = 0;

move_speed = 0.1;


//==================================================
// BASE CAMERA SIZE
//==================================================
baseCamW = camera_get_view_width(view_camera[0]);
baseCamH = camera_get_view_height(view_camera[0]);


//==================================================
// ZOOM
//==================================================
zoom = 1;
target_zoom = 1;
zoom_speed = 0.1;


//==================================================
// SHAKE
//==================================================
shake_intensity = 0;
shake_time = 0;
