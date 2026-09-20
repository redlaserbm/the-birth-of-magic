function scr_dict_rarium(_text_id){
	
	switch(_text_id){
		
		// To trigger when Constance obtains rarium for the first time
		case("rarium_get"):
			scr_text(pt_constance, 0, "So this is that *magic* that Lagrange was talking about.", [scr_draw_bg(bg_rarium_get, 0)]);
			scr_text(pt_constance, 0, "Rarium.");
			scr_text(pt_constance, 0, "Up until now its existence had only been theorized.");
			scr_text(pt_constance, 0, "*Gulp* Well, this isn't just a theory anymore...");
            scr_text(pt_constance, 0, "...");
            scr_goto("rarium_get_1");
            break;
        
        case("rarium_get_1"):
            scr_text(pt_constance, 0, "That guy that tried to kill me earlier...");
            scr_text(pt_constance, 0, "He couldn't have been the only one...");
            scr_text(pt_constance, 0, "I don't think I have any other choice but to give this *rarium* a spin...");
            scr_text(pt_constance, 0, "and see what it can do.");
			scr_text(pt_constance, 0, "I wonder possibilities lie ahead...");
			scr_room_goto(room_next(room));
			break;
    }
}