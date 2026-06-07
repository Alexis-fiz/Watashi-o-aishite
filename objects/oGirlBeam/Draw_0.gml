if (!instance_exists(target)) { instance_destroy(); exit; }
if (!instance_exists(owner))  { instance_destroy(); exit; }

//==================================================
// TARGET POSITION (boy chest/eyes)
//==================================================
var ex = target.x - BEAM_GIRL_TARGET_OFFSET_X;
var ey = target.y - BEAM_GIRL_TARGET_OFFSET_Y;

//==================================================
// EYE POSITIONS (girl)
//==================================================
var eye_y       = owner.y - BEAM_GIRL_EYE_OFFSET_Y;
var left_eye_x  = owner.x - BEAM_GIRL_EYE_OFFSET_X;
var right_eye_x = owner.x - BEAM_GIRL_EYE_OFFSET_X;

//==================================================
// DIRECTIONS
//==================================================
var ldx = ex - left_eye_x;
var ldy = ey - eye_y;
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
draw_line_width(left_eye_x,  eye_y, left_bx,  left_by,  8);
draw_line_width(right_eye_x, eye_y, right_bx, right_by, 8);

//==================================================
// INNER ORANGE CORE
//==================================================
draw_set_color(make_color_rgb(255, 140, 0));
draw_line_width(left_eye_x,  eye_y, left_bx,  left_by,  4);
draw_line_width(right_eye_x, eye_y, right_bx, right_by, 4);

//==================================================
// RESET
//==================================================
draw_set_color(c_white);
