var _start_key = keyboard_check_pressed(global.buttons.start);
var _b_button = keyboard_check_pressed(global.buttons.b_button);
var _key_up = keyboard_check_pressed(global.buttons.dpad_up);
var _key_down = keyboard_check_pressed(global.buttons.dpad_down);

if (_b_button) {
	instance_create_depth(0,0,0, obj_init);
    if (cursor_pos == 0) {
        instance_create_depth(0,0,depth-1,obj_transition, {target_room: rm_cutscene_intro});
        instance_destroy();
    } else {
        scr_game_load();
    }
	

}

if (_key_up) {
    cursor_pos -= 1;
    audio_play_sound(sfx_scroll, 1, false);
}

if (_key_down) {
    cursor_pos += 1;
    audio_play_sound(sfx_scroll, 1, false);
}

cursor_pos = clamp(cursor_pos, 0, 1);