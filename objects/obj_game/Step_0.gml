/// @description Saving/Loading

timer += 1;

// save_key = keyboard_check_pressed(ord("S"));
// load_key = keyboard_check_pressed(ord("U"));
save_key = false;
load_key = false;

if (save_key) {
	scr_game_save();	
} else if (load_key) {
	scr_game_load();	
};

// FOR TRACKING CERTAIN REAL-TIME EVENT TRIGGERS
if (state.rarium_count > 0 && !state.flags.obtained_first_rarium) {
	state.flags.obtained_first_rarium = true;
	instance_create_depth(
		camera_get_view_x(view_camera[0]),
		camera_get_view_y(view_camera[1]),
		0,
		obj_transition,
		{target_text_id: "rarium_get"}
		);
}
