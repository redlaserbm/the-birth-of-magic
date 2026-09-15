/// @description Insert description here
// You can write your code in this editor

var _valid_position = false;
var _tries = 0;

var _target_position_x = 8;
var _target_position_y = 8;

if (timer % 1 == 0) {
	while ((!_valid_position) && (_tries < 4)) {
		var _grid_test_x = grid_x;
		var _grid_test_y = grid_y;
		
		switch(radians) {
	
			case 0:
				_grid_test_x = grid_x + 1;	
				_tries += 1;
				break;
		
			case 90:
				_grid_test_y = grid_y - 1;
				_tries += 1;
				break;
	
			case 180:
				_grid_test_x = grid_x - 1;
				_tries += 1;
				break;
		
			case 270:
				_grid_test_y = grid_y + 1;
				_tries += 1;
				break;
		}
		
		show_debug_message("SETTING _grid_test: (" + string(_grid_test_x) + "," + string(_grid_test_y) + ")"); 

		_target_position_x = GRID_SIZE*_grid_test_x + GRID_SIZE/2;
		_target_position_y = GRID_SIZE*_grid_test_y + GRID_SIZE/2;
	
		if (
		(_target_position_x == clamp(_target_position_x, 0, SCREEN_WIDTH)) && 
		(_target_position_y == clamp(_target_position_y, 0, SCREEN_HEIGHT)) &&
		!position_meeting(_target_position_x, _target_position_y, obj_transition_block)
		) {
			show_debug_message("FOUND VALID POSITION AT (" + string(_target_position_x) + "," + string(_target_position_y) + ")");
			_valid_position = true;
			grid_x = _grid_test_x;
			grid_y = _grid_test_y;
		} else {
			radians = (radians + 270) % 360	
		}
	}

	if (_valid_position) {
		// If we found a valid position, add it to the list of positions we should draw
		// transition blocks at
		// array_insert(indexes_to_draw, -1, [_target_position_x, _target_position_y]);	
		instance_create_depth(_target_position_x, _target_position_y, scr_front(), obj_transition_block);
	} else {
		// If we didn't find a valid position, we must have run out of places to look!
		show_debug_message("DESTROYING OBJ_TRANSITION");
		room_goto(target_room);
		instance_destroy(obj_transition_block);
		instance_destroy();
	}
}

timer += 1;