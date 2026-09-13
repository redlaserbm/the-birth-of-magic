state.standby = false;

if state.active {
	state.num_interactions++;
	if state.num_interactions < 2 {
		scr_textbox_create("npc_test");	
	} else {
		scr_textbox_create("npc_test_1");
	}
	
}