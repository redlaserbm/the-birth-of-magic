var _camera_x = camera_get_view_x(view_camera[0]);
var _camera_y = camera_get_view_y(view_camera[0]);

if (bg_to_draw != noone) {
	draw_sprite(bg_to_draw, 0, _camera_x, _camera_y);	
} else {
	foo = 0;	
}

if (instance_number(obj_textbox) > 0) && (depth < obj_textbox.depth) {
	obj_textbox.depth = depth-1;	
}