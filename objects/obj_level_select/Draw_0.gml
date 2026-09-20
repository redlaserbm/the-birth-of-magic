var _select_button = keyboard_check_pressed(global.buttons.select) && grace_timer > 5;
var _key_left = keyboard_check_pressed(global.buttons.dpad_left);
var _key_right = keyboard_check_pressed(global.buttons.dpad_right);
var _a_button = keyboard_check_pressed(global.buttons.a_button);
var _b_button = keyboard_check_pressed(global.buttons.b_button);

var _camera_x = camera_get_view_x(view_camera[0]);
var _camera_y = camera_get_view_y(view_camera[0]);

if (_a_button || _select_button) {
    instance_destroy();
}

if (state.active) {
    
    var _vertical_spacing = 8;
    var _border = 2;
    
    if (_key_right) {
        index += 1;
        audio_play_sound(sfx_scroll, 1, false);
    }
    if (_key_left) {
        index -= 1;
        audio_play_sound(sfx_scroll, 1, false);
    }
    
    index = clamp(index, 0, array_length(obj_game.state.visited_rooms)-1);

    // How much vertical space does the text below occupy?    
    var _text_block_height = string_height("foobar") + _vertical_spacing;
    
    // Draw the *back* of the level select menu
    draw_sprite_stretched(
        spr_square_dark_blurple,
        0,
        _camera_x + 0,
        _camera_y + SCREEN_HEIGHT/2 - _text_block_height/2 - _border,
        SCREEN_WIDTH,
        _text_block_height + 2*_border
    );
    
    // Draw the "level select" text
    var _level_select_text = "Select Level";
    var _level_select_width = string_width(_level_select_text);
    draw_text_colour(
        _camera_x + SCREEN_WIDTH/2 - _level_select_width/2,
        _camera_y + SCREEN_HEIGHT/2 - _text_block_height/2,
        _level_select_text,
        PINK, PINK, PINK, PINK, 1
    );
    
    // Draw the selected level
    var _selected_level_text = "foo";
    var _room_of_interest = obj_game.state.visited_rooms[index];
    if (ds_map_exists(global.room_display_names, _room_of_interest)) { 
        _selected_level_text = string(ds_map_find_value(global.room_display_names, obj_game.state.visited_rooms[index]));
    } else {
        _selected_level_text = string(obj_game.state.visited_rooms[index]);
    }
    
    var _selected_level_width = string_width(_selected_level_text);
    draw_text_colour(
        _camera_x + SCREEN_WIDTH/2 - _selected_level_width/2,
        _camera_y + SCREEN_HEIGHT/2 + -_text_block_height/2 + _vertical_spacing,
        _selected_level_text,
        LIGHT_PINK, LIGHT_PINK, LIGHT_PINK, LIGHT_PINK, 1
    );
    
    if (_b_button) {
        instance_create_depth(0,0,0,obj_transition, {target_room: _room_of_interest });
        instance_destroy();
    }
}