if (!instance_exists(target)) {
    instance_destroy();
    exit;
}

if (!instance_exists(owner)) {
    instance_destroy();
    exit;
}

// CRITICAL: Verify oPlayer still exists before accessing
if (!instance_exists(oPlayer)) {
    instance_destroy();
    exit;
}

//==================================================
// TARGET POSITION
//==================================================
var _target = oPlayer.facing ? BEAM_PLAYER_OFFSET_X: -BEAM_PLAYER_OFFSET_X;
var ex = target.x - _target;
var ey = target.y - 234;

//==================================================
// EYE POSITIONS
//==================================================
var eye_y = owner.y - BEAM_PLAYER_OFFSET_Y;
var _right = oPlayer.facing ? facing_right_left_eye: facing_left_left_eye;
var _left = oPlayer.facing ? facing_right_right_eye: facing_left_right_eye;

log(_right,"   ", _left);
var left_eye_x  = owner.x + _right;
var right_eye_x = owner.x + _left;

//==================================================
// LEFT EYE DIRECTION
//==================================================
var ldx = ex - left_eye_x;
var ldy = ey - eye_y;

//==================================================
// RIGHT EYE DIRECTION
//==================================================
var rdx = ex - right_eye_x;
var rdy = ey - eye_y;

//==================================================
// GROWING BEAM ENDPOINTS
//==================================================
var left_bx  = left_eye_x  + ldx * progress;
var left_by  = eye_y       + ldy * progress;

var right_bx = right_eye_x + rdx * progress;
var right_by = eye_y       + rdy * progress;


//==================================================
// OUTER WHITE BEAM
//==================================================
draw_set_color(c_white);

draw_line_width(
    left_eye_x,
    eye_y,
    left_bx,
    left_by,
    8
);

draw_line_width(
    right_eye_x,
    eye_y,
    right_bx,
    right_by,
    8
);


//==================================================
// INNER PINK CORE
//==================================================
draw_set_color(make_color_rgb(255, 105, 180));

draw_line_width(
    left_eye_x,
    eye_y,
    left_bx,
    left_by,
    4
);

draw_line_width(
    right_eye_x,
    eye_y,
    right_bx,
    right_by,
    4
);


//==================================================
// RESET
//==================================================
draw_set_color(c_white);