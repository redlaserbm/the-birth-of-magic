/// @description Insert description here
// You can write your code in this editor

// DEV NOTE: It may be a better practice to write this UI logic in a separate object
// This is the "cheapest" option without having to increasing complexity of code objects

var _camera_x = camera_get_view_x(view_camera[0]);
var _camera_y = camera_get_view_y(view_camera[0]);

depth = -1;

// Logic to prevent GUI elements from displaying whenever an activated object is present
var _active_instances = false;
for (var _i=0; _i < instance_number(obj_interactable); _i++) {
	var _obj = instance_find(obj_interactable, _i);
	if _obj.state.active {
		_active_instances = true;
		break;
	}
};

if (!(_active_instances) && state.flags.obtained_first_rarium){ 
    
    // DRAWING THE RARIUM COUNTER
    // Compute the height/width of the rarium counter and its location
    var _rarium_counter_width =  string_width(string(state.rarium_count));
    var _rarium_counter_height =  string_height(string(state.rarium_count));
    var _rarium_counter_x = _camera_x + SCREEN_WIDTH - _rarium_counter_width - 4;
    var _rarium_counter_y = _camera_y + SCREEN_HEIGHT - 12;
    
    var _border = 2;
    var _icon_space = 16;
    
    var _space_for_spell_cost = 10;
    
    // Draw a rectangle to display the rarium counter on top of
    draw_sprite_stretched(
        spr_square_dark_blurple,
        0,
        _rarium_counter_x - _icon_space - _space_for_spell_cost - _border,
        _rarium_counter_y - _border + 1,
        _rarium_counter_width + _icon_space + _space_for_spell_cost + 2*_border,
        _rarium_counter_height + _border
    );
    
    // Current rarium count
    draw_text(
    	_rarium_counter_x,
    	_rarium_counter_y, 
    	string(state.rarium_count)
    	);
    	
    // Draw the rarium icon
    draw_sprite(ic_rarium, 0, _rarium_counter_x - _icon_space, _rarium_counter_y + 1); 
    
    // Cost of current spell
    if (instance_number(obj_constance) > 0) {
        draw_text_colour(
           	_rarium_counter_x - _icon_space - _space_for_spell_cost,
           	_rarium_counter_y, 
           	string(obj_constance.current_spell.cost),
            PINK, PINK, PINK, PINK, 1
           	);
    }
    
    // DRAWING THE CURRENT SPELL
    if (instance_number(obj_constance) > 0) {
        var _spell_display_x = 2*_border + _camera_x;
        var _spell_display_width = string_width(obj_constance.current_spell.name);
        
        draw_sprite_stretched(
            spr_square_dark_blurple,
            0,
            _spell_display_x - _border,
            _rarium_counter_y - _border + 1,
            _spell_display_width + 2*_border,
            _rarium_counter_height + _border
        );
    
    
        draw_text(_spell_display_x ,_rarium_counter_y, obj_constance.current_spell.name);
    }
}
