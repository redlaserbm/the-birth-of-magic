var _w = string_width(amount);
var _h = string_height(amount);

draw_sprite(spr_rarium_bundle, 0, x,y);

draw_text_colour(
    x + GRID_SIZE/2 - _w/2 + 2,
    y + GRID_SIZE/2 - _h/2,
    string(amount),
    DARK_BLURPLE, DARK_BLURPLE, DARK_BLURPLE, DARK_BLURPLE, 1
);