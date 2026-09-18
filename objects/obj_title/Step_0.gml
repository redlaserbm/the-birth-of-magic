var _start_key = keyboard_check_pressed(global.buttons.start);
var _b_button = keyboard_check_pressed(global.buttons.b_button);

if (_start_key) {
	instance_create_depth(0,0,0, obj_init);
	instance_create_depth(0,0,depth-1,obj_transition, {target_room: rm_cutscene_intro});
    instance_destroy();
}