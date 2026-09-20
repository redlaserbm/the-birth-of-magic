/// @description Saving/Loading

timer += 1;

save_key = false;
load_key = false;
// save_key = keyboard_check_pressed(ord("S"));
// load_key = keyboard_check_pressed(ord("D"));


if (save_key) {
	scr_game_save();	
} else if (load_key) {
	scr_game_load();	
};

// FOR QUICKLY MOVING BETWEEN ROOMS
if global.debug {
    if keyboard_check_pressed(ord("Q")) {
        room_goto_previous();
    }
    if keyboard_check_pressed(ord("E")) {
        room_goto_next();
        // instance_create_depth(0,0,0,obj_transition, {target_room: room_next(room)});
    }
}