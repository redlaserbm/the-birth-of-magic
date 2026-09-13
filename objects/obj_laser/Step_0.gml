
var _active_instances = false;
for (var _i=0; _i < instance_number(obj_interactable); _i++) {
	var _obj = instance_find(obj_interactable, _i);
	if _obj.state.active {
		_active_instances = true;
		break;
	}
};

if !(_active_instances) {
	// Check what keys are pressed
	var _key_right = keyboard_check(global.buttons.dpad_right);
	var _key_up = keyboard_check(global.buttons.dpad_up);
	var _key_left = keyboard_check(global.buttons.dpad_left);
	var _key_down = keyboard_check(global.buttons.dpad_down);

	var _b_button = keyboard_check_pressed(ord("X"));

	// Only process movement inputs on frames in which Laser is on a square
	if ((x+GRID_SIZE/2) % GRID_SIZE == 0) & ((y+GRID_SIZE/2) % GRID_SIZE == 0) {
		speed = 0;
		if _key_right {
			if ( not collision_point(x+GRID_SIZE, y, obj_wall, false, true) ) { speed = move_speed; }
			sprite_index = spr_laser_right;
			direction = 0;
		} else if _key_up {
			if ( not collision_point(x, y - GRID_SIZE, obj_wall, false, true) ) { speed = move_speed; }
			direction = 90;
			sprite_index = spr_laser_up;
		} else if _key_left {
			if ( not collision_point(x - GRID_SIZE, y, obj_wall, false, true) ) { speed = move_speed; }
			direction = 180;
			sprite_index = spr_laser_left;
		} else if _key_down {
			if ( not collision_point(x, y + GRID_SIZE, obj_wall, false, true) ) { speed = move_speed; }
			direction = 270;
			sprite_index = spr_laser_down;
		} else {
			speed = 0;
		}
	}

	if (speed == 0) {
		sprite_index = spr_laser_idle;
		image_index = direction/90;
	}

	// FOR ACTIVATING OBJECTS
	var _fudge_x = cos(direction*pi/180);
	var _fudge_y = sin(direction*pi/180);

	if (_b_button) {
		var _interactable = collision_point(x + GRID_SIZE*_fudge_x,y - GRID_SIZE*_fudge_y,obj_npc_test, false, true);
		if (_interactable) {
			scr_activate(_interactable);
		}
	}
	
}
