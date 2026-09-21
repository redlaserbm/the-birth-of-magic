
var _fudge_y = 0;
for (var _i = 0; _i < array_length(credits); _i++) {
    var _key = credits[_i][0];
    var _values = credits[_i][1];
    
    var _title_width = string_width(_key);
    
    
    draw_text_colour(
        SCREEN_WIDTH/2 - _title_width/2, 
        credits_start_y + credits_shift + _fudge_y, 
        _key, 
        PINK,PINK,PINK,PINK, 1
    );
    
    _fudge_y = _fudge_y + vertical_spacing;
    
    for (var _j = 0; _j < array_length(_values); _j++) {
        var _contributor_width = string_width(_values[_j]);
        draw_text_colour(
            SCREEN_WIDTH/2 - _contributor_width/2, 
            credits_start_y + credits_shift + _fudge_y, 
            _values[_j], 
            LIGHT_PINK,LIGHT_PINK,LIGHT_PINK,LIGHT_PINK, 1
        );
        _fudge_y = _fudge_y + vertical_spacing;
    }
    
    
    _fudge_y = _fudge_y + vertical_spacing;
}

_fudge_y = _fudge_y + 6*vertical_spacing;

var _stats_string = "Final Rarium Count";
var _rarium_number = string(obj_game.state.rarium_count);

var _stats_string_width = string_width(_stats_string);
var _rarium_number_width = string_width(_rarium_number);

draw_text_colour(
    SCREEN_WIDTH/2 - _stats_string_width/2, 
    credits_start_y + credits_shift + _fudge_y - (string_height(_stats_string) - vertical_spacing)/2, 
    _stats_string, 
    PINK,PINK,PINK,PINK, 1
);

draw_text_colour(
    SCREEN_WIDTH/2 - _rarium_number_width/2, 
    credits_start_y + credits_shift + _fudge_y + vertical_spacing - (string_height(_stats_string) - vertical_spacing)/2, 
    _rarium_number, 
    LIGHT_PINK,LIGHT_PINK,LIGHT_PINK,LIGHT_PINK, 1
);


if (timer % 5 == 0 && ((credits_start_y + credits_shift + _fudge_y) > SCREEN_HEIGHT/2 - (string_height(_stats_string) + vertical_spacing)/2)) {
    credits_shift -= 1;
}
timer += 1;

