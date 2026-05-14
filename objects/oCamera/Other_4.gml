if (!instance_exists(oPlayer)) {
    exit;
}

var _camWidth = camera_get_view_width(view_camera[0]);
var _camHeight = camera_get_view_height(view_camera[0]);

var _camX = oPlayer.x - _camWidth / 2;
var _camY = oPlayer.y - _camHeight / 2;

finalCamX = clamp(
    _camX,
    0,
    room_width - _camWidth
);

finalCamY = clamp(
    _camY,
    0,
    room_height - _camHeight
);


// IMPORTANT
// Snap to whole pixels
finalCamX = floor(finalCamX);
finalCamY = floor(finalCamY);