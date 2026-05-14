//==================================================
// FULLSCREEN TOGGLE
//==================================================
if (keyboard_check_pressed(vk_alt)) {
    window_set_fullscreen(!window_get_fullscreen());
}


//==================================================
// CAMERA REFERENCE
//==================================================
var cam = view_camera[0];


//==================================================
// CAMERA SIZE WITH ZOOM
//==================================================
var camW = baseCamW / zoom;
var camH = baseCamH / zoom;


//==================================================
// TARGET POSITION
//==================================================
var targetX = finalCamX;
var targetY = finalCamY;

if (instance_exists(oPlayer)) {

    targetX = oPlayer.x - camW / 2;
    targetY = oPlayer.y - camH / 2;
}


//==================================================
// ROOM CLAMP
//==================================================
targetX = clamp(
    targetX,
    0,
    room_width - camW
);

targetY = clamp(
    targetY,
    0,
    room_height - camH
);


//==================================================
// SMOOTH CAMERA FOLLOW
//==================================================
finalCamX += (targetX - finalCamX) * camTrailSpeed;
finalCamY += (targetY - finalCamY) * camTrailSpeed;


//==================================================
// PIXEL PERFECT SNAP
//==================================================
finalCamX = floor(finalCamX);
finalCamY = floor(finalCamY);


//==================================================
// CAMERA SHAKE
//==================================================
var shakeX = 0;
var shakeY = 0;

if (shake_time > 0) {

    shake_time -= delta_time / 1000000;

    if (shake_time < 0) {
        shake_time = 0;
    }

    shakeX = random_range(
        -shake_intensity,
        shake_intensity
    );

    shakeY = random_range(
        -shake_intensity,
        shake_intensity
    );
}


//==================================================
// ZOOM SMOOTHING
//==================================================
zoom += (target_zoom - zoom) * zoom_speed;


//==================================================
// FINAL CAMERA SIZE
//==================================================
var newW = floor(baseCamW / zoom);
var newH = floor(baseCamH / zoom);


//==================================================
// APPLY CAMERA SIZE
//==================================================
camera_set_view_size(
    cam,
    newW,
    newH
);


//==================================================
// APPLY CAMERA POSITION
//==================================================
camera_set_view_pos(
    cam,
    floor(finalCamX + shakeX),
    floor(finalCamY + shakeY)
);