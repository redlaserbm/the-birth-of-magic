function scr_dict_end(_text_id){
	
	switch(_text_id){
		
		case("convo"):
			scr_text(pt_imani,1, "He's getting away!");
            scr_text(pt_lackey, 1, "...");
            scr_text(pt_imani, 1, "Don't just stand there! Do something!");
            
            scr_text(pt_lackey, 1, "He's long gone, boss. I don't think we're catching him anytime soon.");
            
            scr_text(pt_imani, 1, "*sigh*");
            scr_text(pt_imani, 1, "Damnit.");
            scr_text(pt_imani, 1, "All these seas sailed for nothin'. What a shame...");
            
            scr_scene_transition(bg_disbelief);
            scr_goto("convo_1");
            break;
        
        case("convo_1"):
            scr_text(pt_imani, 1, "capooey");
            break;
    }
}