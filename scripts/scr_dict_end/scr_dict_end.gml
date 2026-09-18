function scr_dict_end(_text_id){
	
	switch(_text_id){
		
		case("convo"):
            scr_text(pt_lackey, 1, "There he is! The guy that stole all the rarium!");
			scr_text(pt_imani,1, "That's the guy? He's getting away!");
            scr_text(pt_lackey, 1, "...");
            scr_text(pt_imani, 1, "Don't just stand there! Do something!");
            
            scr_text(pt_lackey, 1, "He's long gone, boss. I don't think we're catching him anytime soon.");
            
            scr_text(pt_imani, 1, "*sigh*");
            scr_text(pt_imani, 1, "Damnit.");
            scr_text(pt_imani, 1, "All these seas sailed for nothin'. What a shame!");
            
            scr_scene_transition(bg_disbelief);
            scr_goto("convo_1");
            break;
        
        case("convo_1"):
            scr_text(pt_imani, 0, "You know you're getting a pay cut for this, right?",  [scr_draw_bg(bg_disbelief_imani)]);
            scr_text(pt_lackey, 0, "Not like I was gonna see an ounce of pay anyways...", [scr_draw_bg(bg_disbelief_lackey)]);
            scr_text(pt_imani, 0, "Not with that attitude, y'aint, short stuff.", [scr_draw_bg(bg_disbelief_imani)]);
            scr_text(pt_imani, 0, "Anyways, gather up the rest of the crew, we have a new quest to tackle.");
            scr_text(pt_imani, 0, "We need to figure out where this guy is headed.");
            scr_text(pt_imani, 0, "What kind of power does he have? I need to know for myself.");
            scr_text(pt_lackey, 0, "*Sigh* I'm on it, boss.", [scr_draw_bg(bg_disbelief_lackey)]);
            scr_room_goto(rm_credits);
            break;
    }
}