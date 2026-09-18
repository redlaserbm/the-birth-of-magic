/// @description Insert description here
// You can write your code in this editor

event_inherited();
scr_activate();

// Amount of time (in frames for either a fade out or fade in to occur)
transition_time = 60;
timer = 0;

if !variable_instance_exists(self, "target_room") {
	target_room = noone;	
}

if !variable_instance_exists(self, "target_text_id") {
	target_text_id = noone;	
}

// Dictates the placement of transition tiles for our cool transition
grid_x = -1;
grid_y = 0;

radians = 0;

// indexes_to_draw = [];

show_debug_message("CREATED OBJ_TRANSITION");

audio_play_sound(sfx_transition, 1, false);

if (instance_number(obj_music) > 0) {
    obj_music.bullshit_multiplier = 0;
}

alarm_has_been_set = false;