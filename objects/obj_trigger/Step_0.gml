// CONCERNING GENERIC CUTSCENE TRIGGERS
var _player = instance_place(x,y, obj_constance);
if (_player != noone) {
	instance_create_depth(
		camera_get_view_x(view_camera[0]),
		camera_get_view_y(view_camera[1]),
		0,
		obj_transition,
		{target_text_id: text_id}
		);
	instance_destroy(self);
}