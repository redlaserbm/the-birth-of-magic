// CONCERNING GENERIC CUTSCENE TRIGGERS
// NOTE: This code was originally placed to support dynamic cutscenes
// However, we are moving away from a dynamic cutscene structure
//var _player = instance_place(x,y, obj_constance);
//if (_player != noone) {
	//instance_create_depth(
		//camera_get_view_x(view_camera[0]),
		//camera_get_view_y(view_camera[1]),
		//0,
		//obj_transition,
		//{target_text_id: text_id}
		//);
	//instance_destroy(self);
//}

if (place_meeting(x,y, obj_constance)) {
    obj_game.state.room_cleared = true;
    instance_create_depth(0,0,0,obj_transition, {target_room: room_next(room)});
    instance_destroy();
}