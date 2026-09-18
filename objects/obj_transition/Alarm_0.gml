if variable_instance_exists(self, "end_method") {
    end_method();
    instance_destroy(obj_transition_block);
    instance_destroy();
}

if (target_room) {
    room_goto(target_room);
} else if variable_instance_exists(self, "target_text_id") && (target_text_id != noone) {
    scr_textbox_create(target_text_id);	
}

instance_destroy(obj_transition_block);
instance_destroy();