/// oRhythmNoteHold : Draw
var _held = (note_state == 1);

draw_set_color(_held ? c_lime : make_color_rgb(255, 140, 60));
draw_roundrect_ext(x, y - 8, min(x + hold_px, room_width), y + 8, 8, 8, false);

draw_set_color(_held ? c_white : make_color_rgb(255, 200, 120));
draw_circle(x, y, 11, false);

draw_set_color(c_white);
