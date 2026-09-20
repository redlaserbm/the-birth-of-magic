var _active_instances = false;

var _key_right = false;
var _key_up  = false;
var _key_left = false;
var _key_down = false;
var _b_button_released = false;
var _b_button_held = false; 
var _b_button_pressed = false;
var _a_button = false;
var _start_button = false;
var _select_button = false;

// Logic to prevent the player from moving whenever a cutscene plays
for (var _i=0; _i < instance_number(obj_interactable); _i++) {
	var _obj = instance_find(obj_interactable, _i);
	if _obj.state.active {
		_active_instances = true;
		break;
	}
};

if !(_active_instances) {
	// Check what keys are pressed
	_key_right = keyboard_check(global.buttons.dpad_right);
	_key_up = keyboard_check(global.buttons.dpad_up);
	_key_left = keyboard_check(global.buttons.dpad_left);
	_key_down = keyboard_check(global.buttons.dpad_down);

	_b_button_released = keyboard_check_released(global.buttons.b_button);
    _b_button_held = keyboard_check(global.buttons.b_button);
    _b_button_pressed = keyboard_check_pressed(global.buttons.b_button);
	_a_button = keyboard_check_pressed(global.buttons.a_button);
    
    _start_button = keyboard_check_pressed(global.buttons.start);
    _select_button = keyboard_check_pressed(global.buttons.select);
}

// Only process movement inputs on frames in which Constance is on a square
if ((x+GRID_SIZE/2) % GRID_SIZE == 0) & ((y+GRID_SIZE/2) % GRID_SIZE == 0) {
	speed = 0;
	if _key_right {
		if ( not collision_point(x+GRID_SIZE, y, [obj_wall, obj_guard], false, true) ) { speed = move_speed; }
		sprite_index = spr_constance_right;
		direction = 0;
	} else if _key_up {
		if ( not collision_point(x, y - GRID_SIZE, [obj_wall, obj_guard], false, true) ) { speed = move_speed; }
		direction = 90;
		sprite_index = spr_constance_up;
	} else if _key_left {
		if ( not collision_point(x - GRID_SIZE, y,  [obj_wall, obj_guard], false, true) ) { speed = move_speed; }
		direction = 180;
		sprite_index = spr_constance_left;
	} else if _key_down {
		if ( not collision_point(x, y + GRID_SIZE, [obj_wall, obj_guard], false, true) ) { speed = move_speed; }
		direction = 270;
		sprite_index = spr_constance_down;
	} else {
		speed = 0;
	}
    
    if (_b_button_held) {
        speed = 0;
    }
}

// Idle logic
if (speed == 0) {
	sprite_index = spr_constance_idle;
	image_index = direction/90;
}

// FOR SPELL CASTING
if (obj_game.state.flags.obtained_first_rarium) {
    if (current_spell == noone) {
        current_spell = global.spell_dictionary[spell_index] 
    }
    
    if (_b_button_released && speed = 0 && obj_game.state.rarium_count >= current_spell.cost && grace_period) {
        //cast
        show_debug_message($"casting: {current_spell.name}")
        
        obj_game.state.rarium_count -= current_spell.cost;
        
        current_spell.effect()
        if !is_undefined(current_spell.sfx) {
            audio_play_sound(current_spell.sfx, 1, false);
        }
    }
    
    if (_a_button) {
        //cycle spell
        spell_index++;
        if (spell_index >= array_length(global.spell_dictionary)) spell_index = 0;
        
        current_spell = global.spell_dictionary[spell_index]
        
        audio_play_sound(sfx_scroll, 1, false);
        
        show_debug_message($"Switching spell to: {current_spell.name}");
    }
}

// CONCERNING THE COLLECTION OF RARIUM
var _rarium = instance_place(x,y, obj_rarium);
if (_rarium != noone) {
    obj_game.state.rarium_count += _rarium.amount;
	instance_destroy(_rarium);
}

// OPEN THE LEVEL SELECT MENU
// Admittedly, putting this here compromises functionality a bit, but makes the codebase easier to read
if (_select_button && instance_number(obj_level_select) < 1 && array_length(obj_game.state.visited_rooms) > 0) {
    instance_create_depth(0,0,0,obj_level_select);
}

// CONSTANCE DIES IF THEY ARE HIT BY A SWORD
if (place_meeting(x,y,obj_sword) || _start_button) {
    instance_destroy(self);
    audio_play_sound(sfx_hit_by_sword, 1, false);
    if (instance_number(obj_music) > 0) {
        obj_music.bullshit_multiplier = 0;
    }
    obj_game.alarm[1] = 60;
}

if ((instance_number(obj_textbox) < 1) && _b_button_pressed) {
    grace_period = true;
}