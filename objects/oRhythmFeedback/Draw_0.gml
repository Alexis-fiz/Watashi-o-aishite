/// oRhythmFeedback : Draw
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(life / 45);
draw_set_color(col);
draw_text(x, y, text);
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
