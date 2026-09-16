function scr_dict_ingame(_text_id){
	
	switch(_text_id){
		
		case("rarium_get"):
			scr_text(pt_constance, 1, "Woah, I got rarium!", [scr_draw_bg(bg_rarium, 0)]);
			scr_text(pt_constance, 1, "I wonder what I can do with this element...",[scr_draw_bg(bg_rarium, 0)]);
			scr_transition();
			break;
	}
}