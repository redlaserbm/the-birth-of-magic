function scr_dict_rarium(_text_id){
	
	switch(_text_id){
		
		// To trigger when Constance obtains rarium for the first time
		case("rarium_get"):
			scr_text(pt_constance, 0, "So this is that *magic* that Lagrange was talking about.", [scr_draw_bg(bg_rarium_get, 0)]);
			scr_text(pt_constance, 0, "Rarium.");
			scr_text(pt_constance, 0, "Up until now its existence had only been theorized.");
			scr_text(pt_constance, 0, "*Gulp* Well, it's real now.");
			scr_text(pt_constance, 0, "I can only wonder possibilities lie ahead...");
			scr_room_goto(room_next(room));
			break;
    }
}