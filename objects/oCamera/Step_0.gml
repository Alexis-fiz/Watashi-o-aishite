if keyboard_check_pressed(vk_alt) {
    window_set_fullscreen(!window_get_fullscreen());
}

var cam = view_camera[0];

var camW = baseCamW / zoom;
var camH = baseCamH / zoom;

var targetX = finalCamX;
var targetY = finalCamY;

if (instance_exists(oPlayer)) {
	targetX = oPlayer.x - camW / 2;
	targetY = oPlayer.y - camH / 2;
}

targetX = clamp(targetX, 0, room_width - camW);
targetY = clamp(targetY, 0, room_height - camH);

finalCamX += (targetX - finalCamX) * camTrailSpeed;
finalCamY += (targetY - finalCamY) * camTrailSpeed;

var shakeX = 0;
var shakeY = 0;

if (shake_time > 0) {
    shake_time -= delta_time / 1000000;
    if (shake_time < 0) shake_time = 0;
    shakeX = random_range(-shake_intensity, shake_intensity);
    shakeY = random_range(-shake_intensity, shake_intensity);
}

zoom += (target_zoom - zoom) * 0.1;


var newW = baseCamW / zoom;
var newH = baseCamH / zoom;

camera_set_view_size(cam, newW, newH);

camera_set_view_pos(cam, finalCamX + shakeX, finalCamY + shakeY);